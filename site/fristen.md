# Fristen im Alltag: Wie lange haben Sie Zeit?

Ein Strafzettel, ein Bescheid, ein Fehlkauf, ein Erbfall: Fast immer läuft eine Frist. Die Tabellen zeigen die wichtigsten, wann sie
beginnen, was an freien Tagen gilt und was passiert, wenn Sie zu spät sind. Sie nennen den Regelfall; im Einzelfall kann Ihr Bescheid, Ihr
Vertrag oder ein Sondergesetz etwas anderes vorsehen.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 25. Dezember 2026. Verbindlich ist nur der kundgemachte Text.
</div>

In der Spalte „Freie Tage“ heißt „nächster Werktag“: Endet die Frist an einem Samstag, Sonntag oder Feiertag (bei Behörden und Gerichten
auch am Karfreitag), endet sie erst am nächsten Werktag. Ob der 24. Dezember dazu zählt, ist verschieden. Mehr unter [Freie Tage und Post](#freie-tage-und-post).

## Behörde und Steuer

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Beschwerde gegen einen Bescheid an das Verwaltungsgericht | 4 Wochen | Zustellung oder mündliche Verkündung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 7 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235305/NOR40235305.html) · [Modell](AustrianLawLean/VwGVG/Beschwerde.lean) |
| Einspruch gegen eine Strafverfügung | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Die Strafe wird vollstreckt; Wiedereinsetzung | [§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Anonymverfügung bezahlen | 4 Wochen | Datum der Ausfertigung | nächster Werktag, auch nach dem 24.12. | Sie wird gegenstandslos, die Behörde ermittelt weiter | [§ 49a VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280810/NOR40280810.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Organstrafverfügung bezahlen | 2 Wochen | Übergabe oder Hinterlassen am Tatort | nächster Werktag, auch nach dem 24.12. | Gilt als verweigert, es folgt eine Anzeige | [§ 50 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280811/NOR40280811.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Vorstellung gegen einen Mandatsbescheid | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 57 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280800/NOR40280800.html) · [Modell](AustrianLawLean/AVG/Erlassung.lean) |
| Vorlageantrag gegen eine Beschwerdevorentscheidung | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 15 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235309/NOR40235309.html) · [Modell](AustrianLawLean/VwGVG/Vorverfahren.lean) |
| Beschwerde gegen einen Bescheid des Finanzamts | 1 Monat | Bekanntgabe | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung (§ 308 BAO) | [§ 245 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145084/NOR40145084.html) · [Modell](AustrianLawLean/BAO/Beschwerde.lean) |
| Vorlageantrag an das Bundesfinanzgericht | 1 Monat | Bekanntgabe | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung (§ 308 BAO) | [§ 264 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40189978/NOR40189978.html) · [Modell](AustrianLawLean/BAO/Beschwerde.lean) |
| Arbeitnehmerveranlagung beantragen | 5 Jahre | Ende des Veranlagungsjahres | hier nicht geprüft, früher handeln | Der Antrag ist verspätet | [§ 41 EStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274881/NOR40274881.html) · [Modell](AustrianLawLean/EStG/Veranlagung.lean) |

| Steuererklärung | Bis wann | Beispiel | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Einkommen-, Körperschaft-, Umsatzsteuer, Feststellung | bis Ende Juni über FinanzOnline; Papier nur bei Unzumutbarkeit, dann Ende April, jeweils im Folgejahr | für 2026: Mittwoch, 30. Juni 2027 (Papier: Freitag, 30. April 2027) | nächster Werktag | Verspätungszuschlag bis 10 % möglich, unter 50 Euro keiner | [§ 134 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263545/NOR40263545.html), [§ 135](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40043933/NOR40043933.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |
| Dasselbe mit Steuerberatung in der Quote | 31. März des zweitfolgenden Jahres, bei Verlängerung 30. Juni; betriebliche Feststellung früher | für 2025: Mittwoch, 31. März 2027 | nächster Werktag | Abberufung | [§ 134a BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40258397/NOR40258397.html), [Quotenregelungsverordnung](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40262391/NOR40262391.html) · [Modell](AustrianLawLean/BAO/Erklaerung133.lean) |

**Wiedereinsetzung** heißt: Sie bekommen noch eine Chance, wenn ein unvorhergesehenes oder unabwendbares Ereignis Sie gehindert hat und Sie
höchstens ein geringes Versehen trifft. Der Antrag ist befristet: zwei Wochen nach dem Ende des Hindernisses bei Behörden und
Verwaltungsgerichten ([§ 71 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254634/NOR40254634.html),
[§ 33 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235311/NOR40235311.html)), drei Monate beim Finanzamt
([§ 308 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145137/NOR40145137.html)).

* **Anonym- und Organstrafverfügung:** Das Geld muss innerhalb der Frist auf dem Konto der Behörde ankommen
  ([§ 49a](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280810/NOR40280810.html), [§ 50 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280811/NOR40280811.html)). Überweisen Sie ein paar Tage früher.
* **Sozialversicherung:** Gegen einen Bescheid etwa über Pension oder Krankengeld klagen Sie beim Arbeits- und Sozialgericht, binnen vier
  Wochen ab Zustellung, bei Pension und Pflegegeld binnen drei Monaten ([§ 67 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40150743/NOR40150743.html)).

**Beispiel:** Eine Strafverfügung wird Ihnen am Donnerstag, 10. Dezember 2026, zugestellt. Die zwei Wochen enden rechnerisch am
24. Dezember; der Einspruch ist noch bis Montag, 28. Dezember 2026, rechtzeitig, am 29. Dezember nicht mehr.

## Gericht

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Einspruch gegen einen Zahlungsbefehl | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Der Zahlungsbefehl kann vollstreckt werden; Wiedereinsetzung | [§ 248 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030230/NOR40030230.html) · [Modell](AustrianLawLean/ZPO/Notfristen464.lean) |
| Klagebeantwortung | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Versäumungsurteil auf Antrag der Gegenseite | [§ 230 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030213/NOR40030213.html) · [Modell](AustrianLawLean/ZPO/Klage226.lean) |
| Berufung gegen ein Urteil | 4 Wochen | Zustellung des Urteils | nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren | Das Urteil wird rechtskräftig; Wiedereinsetzung | [§ 464 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039811/NOR12039811.html) · [Modell](AustrianLawLean/ZPO/Notfristen464.lean) |
| Rekurs gegen einen Beschluss (Regelfall) | 14 Tage | Zustellung | nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren | Wiedereinsetzung | [§ 521 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105052/NOR40105052.html) · [Modell](AustrianLawLean/ZPO/Rekursverfahren521.lean) |
| Wiedereinsetzung beantragen | 14 Tage | Wegfall des Hindernisses | nächster Werktag, der 24.12. zählt | Es bleibt bei der Säumnis | [§ 148 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020281/NOR12020281.html) · [Modell](AustrianLawLean/ZPO/VersaeumungWiedereinsetzung.lean) |
| Besitzstörung einklagen | 30 Tage | Kenntnis der Störung | nächster Werktag, der 24.12. zählt | Die Besitzstörungsklage ist verspätet | [§ 454 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020595/NOR12020595.html) · [Modell](AustrianLawLean/ZPO/Besitzstoerung454.lean) |
| Strafurteil: Berufung oder Nichtigkeitsbeschwerde anmelden | 3 Tage | Verkündung; waren Sie nicht dabei: Verständigung | nächster Werktag, der 24.12. zählt | Das Rechtsmittel ist verloren | [§ 284 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267192/NOR40267192.html), [§ 466](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267205/NOR40267205.html) · [Modell](AustrianLawLean/StPO/Beendigung.lean) |

* **Urteil in Ihrer Anwesenheit verkündet:** Waren beide Parteien dabei, muss die Berufung im Zivilprozess zuerst angemeldet werden: sofort
  oder binnen 14 Tagen ab Zustellung der Protokollsabschrift ([§ 461 Abs 2 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124567/NOR40124567.html)).
* **Pause:** Von 15. Juli bis 17. August und von 24. Dezember bis 6. Jänner steht die Frist für Berufung und Rekurs im gewöhnlichen
  Zivilprozess still ([§ 222 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124564/NOR40124564.html)).
* **Keine Pause** gibt es vor den Arbeits- und Sozialgerichten ([§ 39 Abs 4 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124905/NOR40124905.html)), in Außerstreitsachen wie
  Obsorge oder Verlassenschaft ([§ 23 AußStrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124990/NOR40124990.html)), bei Unterhalt, Besitzstörung, einstweiliger Verfügung, Wiedereinsetzung,
  Versäumungs- und Anerkenntnisurteilen und in einigen weiteren Verfahren.
* **Anwalt:** Die Berufung geht an ein höheres Gericht; dort brauchen Sie in der Regel eine Rechtsanwältin oder einen Rechtsanwalt, was
  Geld kostet ([§ 27 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40106053/NOR40106053.html); in Arbeits- und Sozialsachen gelten andere Regeln).
* Revision und Beschwerden an den Verfassungsgerichtshof haben eigene Fristen; sie sind hier nicht erfasst.
* Manche Rekurse haben vier Wochen statt 14 Tage; das steht in [§ 521 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105052/NOR40105052.html).
* Haben Sie die Klage nicht beantwortet und ein Versäumungsurteil bekommen, gibt es je nach Fall einen Widerspruch binnen 14 Tagen
  ([§ 397a ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030256/NOR40030256.html)).

**Beispiel:** Ein Urteil in einer gewöhnlichen Zivilsache wird Ihnen am Donnerstag, 26. November 2026, zugestellt. Die Berufungsfrist ruht vom 24. Dezember bis 6. Jänner und
endet erst am Donnerstag, 7. Jänner 2027.

## Kauf und Vertrag

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume | 14 Tage | Erhalt der Ware | nächster Werktag, der 24.12. zählt | Ohne Belehrung läuft die Frist länger | [§ 11 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162337/NOR40162337.html) · [Modell](AustrianLawLean/FAGG/Ruecktrittsfrist.lean) |
| Rücktritt, weil ein Umstand ausbleibt, den der Unternehmer als wahrscheinlich dargestellt hat (etwa eine Förderung) | 1 Woche | Sie erkennen es und wurden schriftlich belehrt | nächster Werktag, der 24.12. zählt | Rücktritt nicht mehr möglich | [§ 3a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204683/NOR40204683.html) · [Modell](AustrianLawLean/KSchG/RuecktrittFristende.lean) |
| Rücktritt vom Verbraucherkredit (nicht Wohnkredit) | 14 Tage | Vertragsschluss, oder später die Unterlagen | hier nicht geprüft, früher handeln | Ohne Unterlagen läuft die Frist länger | [§ 25 VKrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278371/NOR40278371.html) · [Modell](AustrianLawLean/VKrG/Verbraucherkredit.lean) |
| Gewährleistung bei einer Ware (Verbraucherkauf) | 2 Jahre + 3 Monate | Übergabe | nächster Werktag, der 24.12. zählt | Rechte verjähren | [§ 10 VGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279639/NOR40279639.html), [§ 28](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237889/NOR40237889.html) · [Modell](AustrianLawLean/VGG/Frist.lean) |
| Gewährleistung bei Haus oder Wohnung, auch bei Arbeiten daran (etwa Heizung, Fliesen) | 3 Jahre + 3 Monate | Übergabe | nächster Werktag, der 24.12. zählt | Rechte verjähren | [§ 933 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungHemmung.lean) |
| Gewährleistung bei Reparaturen beweglicher Sachen und beim Kauf von Privat | 2 Jahre + 3 Monate | Übergabe | nächster Werktag, der 24.12. zählt | Rechte verjähren | [§ 933 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungHemmung.lean) |

* **Gewährleistung:** Die erste Zahl ist die Zeit, in der sich der Mangel zeigen muss, die zweite die Zeit danach für die Klage. Zeigen Sie
  den Mangel rechtzeitig an, können Sie ihn gegen eine noch offene Rechnung später noch einwenden.
* **Rücktritt:** Es genügt, die Erklärung innerhalb der Frist abzusenden.
* **Wann die 14 Tage beim Online-Kauf beginnen:** bei Dienstleistungen, Strom, Gas, Wasser und Downloads schon mit dem Vertragsschluss, bei
  regelmäßigen Lieferungen mit der ersten Ware ([§ 11 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162337/NOR40162337.html)).
* **Ausnahmen:** Viele Verträge haben kein Rücktrittsrecht, etwa Maßanfertigungen oder Zimmer und Veranstaltungen zu einem festen Termin
  ([§ 18 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245435/NOR40245435.html)) und Haustürgeschäfte bis 50 Euro ([§ 1 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279239/NOR40279239.html)).
* **Ohne Belehrung** beim Online-Kauf verlängert sich die Rücktrittsfrist um höchstens zwölf Monate
  ([§ 12 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162338/NOR40162338.html)).
* **Haustürgeschäft:** Gilt das Gesetz für Online- und Haustürverträge nicht, kann ein Rücktritt nach [§ 3 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204682/NOR40204682.html)
  möglich sein, nicht aber, wenn Sie den Kontakt selbst gesucht haben.
* **Ausbleibende Umstände:** Dieses Recht endet spätestens einen Monat, nachdem beide den Vertrag erfüllt haben, und besteht nicht, wenn
  Sie beim Verhandeln wissen mussten, dass der Umstand ausbleibt ([§ 3a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204683/NOR40204683.html)).
* **Wohnkredit:** Hier gelten keine 14 Tage; ein Rücktritt ist nur in bestimmten Fällen binnen zwei Werktagen möglich
  ([§ 13 HIKrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40176283/NOR40176283.html)).
* **Gebrauchte Waren:** Die zwei Jahre können auf ein Jahr verkürzt werden, wenn das im Einzelnen ausgehandelt wird, bei Autos erst ein Jahr
  nach der Erstzulassung ([§ 10 Abs 4 VGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279639/NOR40279639.html)). Zwischen Privaten kann der Vertrag kürzere Fristen vorsehen
  ([§ 933 Abs 4 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html)).
* **Garantie:** Eine Dauer schreibt das Gesetz nicht vor; es gilt, was in der Garantieerklärung steht
  ([§ 9a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237226/NOR40237226.html)).
* **Versicherung:** Vom Vertrag können Sie binnen 14 Tagen zurücktreten, bei Lebensversicherungen binnen 30 Tagen
  ([§ 5c VersVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279617/NOR40279617.html)).

**Beispiel:** Ihre Online-Bestellung kommt am Freitag, 12. März 2027, an. Die 14 Tage enden am Karfreitag, 26. März; ob das Ende deswegen
auf Dienstag, 30. März, rückt, ist nicht sicher. Senden Sie den Rücktritt bis 26. März ab.

## Wohnen

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Kündigung bei monatlicher Miete (wenn nichts anderes vereinbart ist): so lange vor dem Kündigungstermin zustellen | 1 Monat | rückwärts vom Kündigungstermin | rückt nicht | Zu diesem Termin ist es zu spät | [§ 560 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020706/NOR12020706.html) · [Modell](AustrianLawLean/ZPO/Aufkuendigung560.lean) |
| Einwendungen gegen eine gerichtliche Aufkündigung | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Die Aufkündigung wird rechtskräftig; Wiedereinsetzung | [§ 562 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039902/NOR12039902.html) · [Modell](AustrianLawLean/ZPO/Aufkuendigung560.lean) |
| Zu hohen Mietzins überprüfen lassen | 3 Jahre | Mietzinsvereinbarung | nächster Werktag, der 24.12. zählt | Die Unwirksamkeit kann nicht mehr geltend gemacht werden | [§ 16 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273694/NOR40273694.html) · [Modell](AustrianLawLean/MRG/Mietzins.lean) |
| Wohnung oder Haus am Tag der ersten Besichtigung zugesagt: zurücktreten | 1 Woche | Ihre Zusage, frühestens mit Kopie und Belehrung | nächster Werktag, der 24.12. zählt | Rücktritt nicht mehr möglich | [§ 30a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162138/NOR40162138.html) · [Modell](AustrianLawLean/KSchG/Immobiliengeschaefte.lean) |

* **Monatliche Miete:** Ein Samstag oder Feiertag verschiebt den letzten Tag der Zustellung nicht. Gilt das Mietrechtsgesetz, kann der
  Mieter auch schriftlich kündigen ([§ 33 Abs 1 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105103/NOR40105103.html)).
* **Besichtigung am selben Tag:** nur, wenn Sie oder nahe Angehörige die Wohnung dringend brauchen; spätestens einen Monat nach der
  Besichtigung ist Schluss ([§ 30a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162138/NOR40162138.html)).
* **Befristete Verträge:** Bei befristeten Mietverhältnissen läuft die Frist für die Mietzinsprüfung frühestens sechs Monate nach Ende oder
  Umwandlung des Vertrags ab. Als Mieterin oder Mieter können Sie nach einem Jahr mit drei Monaten Frist zum Monatsletzten kündigen
  ([§ 29 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273695/NOR40273695.html)); dort steht auch die Mindestdauer einer
  Befristung.
* Diese Regeln des Mietrechtsgesetzes gelten nicht für jede Wohnung.

**Beispiel:** Sie wollen zum 31. Jänner 2027 aufkündigen. Die Aufkündigung muss spätestens am Donnerstag, 31. Dezember 2026, zugestellt sein.

## Arbeit

<div class="warnung">
<b>Achtung Verfall:</b> Arbeits- und Kollektivverträge sehen oft viel kürzere Fristen vor, manchmal nur wenige Monate. Lohn, Überstunden
oder Zulagen können dann lange vor drei Jahren verloren sein.
</div>

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Kündigung anfechten | 2 Wochen | Zugang der Kündigung | nächster Werktag, auch nach dem 24.12. | Anfechtung nicht mehr möglich | [§ 105 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245727/NOR40245727.html) · [Modell](AustrianLawLean/ArbVG/Kuendigungsverfahren.lean) |
| Urlaub verjährt | 2 Jahre | Ende des Urlaubsjahres | nächster Werktag, der 24.12. zählt | Der Urlaub ist verjährt | [§ 4 UrlG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40137145/NOR40137145.html) · [Modell](AustrianLawLean/UrlG/Verjaehrung.lean) |
| Nach Entlassung oder Austritt Entschädigung einklagen | 6 Monate | Tag, an dem Sie klagen konnten | hier nicht geprüft, früher handeln | Der Anspruch ist verloren | [§ 1162d ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018902/NOR12018902.html) · [Modell](AustrianLawLean/ABGB/DienstvertragAufloesung.lean) |

* **Kündigung anfechten:** Die zwei Wochen gelten, wenn der Betriebsrat geschwiegen oder zugestimmt hat, und auch, wenn es keinen gibt,
  obwohl einer zu wählen wäre ([§ 107 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40123098/NOR40123098.html)). Hat er widersprochen, verlangen Sie sofort, dass er anfechtet; tut er
  es nicht, haben Sie danach zwei Wochen. In sehr kleinen Betrieben ohne Pflicht zu einem Betriebsrat gibt es diese Anfechtung nicht. Für die
  Entlassung gilt Ähnliches ([§ 106 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12097081/NOR12097081.html)).
* **Entschädigung:** Für Angestellte steht dieselbe Frist in [§ 34 AngG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12092403/NOR12092403.html); sie beginnt nach dem Tag der Entlassung oder des
  Austritts.
* **Urlaub:** Der im EU-Recht gesicherte Teil verjährt nach der Rechtsprechung nicht, wenn der Arbeitgeber Sie nicht zum Verbrauch
  aufgefordert und auf die Folge hingewiesen hat. Die Verschiebung an freien Tagen ist eine Auslegung.
* **Probezeit:** höchstens ein Monat; in dieser Zeit kann jede Seite jederzeit auflösen
  ([§ 19 AngG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12092388/NOR12092388.html)).
* **Kündigungsfristen:** für Angestellte in [§ 20 AngG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40198599/NOR40198599.html), für
  Arbeiter in [§ 1159 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273789/NOR40273789.html). Kollektivverträge können Abweichendes
  vorsehen.

**Beispiel:** Ihr Urlaubsjahr endete am 31. Dezember 2024. Am Donnerstag, 31. Dezember 2026, ist der Urlaub noch nicht verjährt, am
1. Jänner 2027 schon.

## Familie und Erbe

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Pflichtteil einklagen | 3 Jahre, höchstens 30 Jahre | Kenntnis der maßgebenden Tatsachen | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1487a ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173068/NOR40173068.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKurzeFristen.lean) |
| Scheidung wegen Verschuldens | 6 Monate, höchstens 10 Jahre | Kenntnis des Scheidungsgrundes | nächster Werktag, der 24.12. zählt | Dieser Scheidungsgrund zählt nicht mehr | [§ 57 EheG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40013413/NOR40013413.html) · [Modell](AustrianLawLean/EheG/Scheidung.lean) |
| Vertrag wegen Irrtums anfechten | 3 Jahre | Vertragsabschluss | nächster Werktag, der 24.12. zählt | Das Recht ist verjährt | [§ 1487 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173066/NOR40173066.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |
| Rekurs in Familien-, Erb- und anderen Außerstreitsachen (Regelfall) | 14 Tage | Zustellung | nächster Werktag, der 24.12. zählt | Der Rekurs ist verspätet | [§ 46 AußStrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124991/NOR40124991.html) · [Modell](AustrianLawLean/AussStrG/Rekurs.lean) |

* **Pflichtteil:** Die drei Jahre beginnen frühestens ein Jahr nach dem Tod. Die dreißig Jahre laufen ab dem Tod.
* **Scheidung:** Die sechs Monate laufen nicht, solange die häusliche Gemeinschaft aufgehoben ist. Fordert der schuldige Teil Sie auf,
  zurückzukommen oder zu klagen, laufen sie ab dem Empfang dieser Aufforderung. Die zehn Jahre zählen ab dem Eintritt des Scheidungsgrundes.
* **Irrtum:** Die drei Jahre gelten nur, wenn die andere Seite nicht arglistig getäuscht hat; die Anfechtung wegen Drohung ist hier nicht
  geprüft.
* **Erbantritt:** Eine gesetzliche Frist gibt es so nicht; das Gericht setzt eine Frist von mindestens vier Wochen
  ([§ 157 AußStrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204947/NOR40204947.html)).

**Beispiel:** Ein Angehöriger ist am 12. März 2026 gestorben, Sie haben die nötigen Tatsachen bald gewusst. Die drei Jahre für den Pflichtteil
beginnen am 12. März 2027 und enden am Dienstag, 12. März 2030.

## Schaden und Verjährung

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Schadenersatz | 3 Jahre, höchstens 30 Jahre | Kenntnis von Schaden und Schädiger | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1489 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019236/NOR12019236.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungSchadenersatz.lean) |
| Rechnungen für Waren und Leistungen eines Betriebs | 3 Jahre | Tag, an dem eine Rechnung möglich war | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1486 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |
| Andere Forderungen, wenn Gesetz oder Vertrag nichts Kürzeres bestimmt | 30 Jahre | erste Möglichkeit, das Recht auszuüben | nächster Werktag, der 24.12. zählt | Das Recht ist verjährt | [§ 1478 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019224/NOR12019224.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |

* **Lohn, Miete und Honorare** verjähren in drei Jahren ([§ 1486 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html)).
* **Kürzer** kann es beim Schadenersatz sein: Gegen den Staat (Amtshaftung) ist spätestens nach 10 Jahren Schluss
  ([§ 6 AHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40153328/NOR40153328.html)), und Ansprüche aus Produkthaftung erlöschen 10 Jahre, nachdem das Produkt in den Verkehr gebracht wurde
  ([§ 13 PHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12036592/NOR12036592.html)).

Verjährung heißt: Sie verlieren die Möglichkeit, den Anspruch gegen eine Einrede der anderen Seite durchzusetzen. Eine Klage vor dem
Fristende, die Sie ordentlich weiterbetreiben, wahrt die Frist. Ausnahmen, Hemmungen und Unterbrechungen sind hier nicht dargestellt.

**Beispiel:** Unfall am 3. Dezember 2026, Schaden und Schädiger sind gleich bekannt: Die Klage kann noch am 3. Dezember 2029 eingebracht werden,
am 4. Dezember 2029 nicht mehr.

## Firma: Jahresabschluss

Hier geht es um GmbH und AG, auch um GmbH & Co KG ohne einen Menschen als Vollhafter. Gezählt wird ab dem Ende des Geschäftsjahrs, meist dem 31. Dezember.

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Jahresabschluss aufstellen und dem Aufsichtsrat vorlegen (falls es einen gibt) | 5 Monate | Ende des Geschäftsjahrs | nächster Werktag, der 24.12. zählt | Zwangsstrafen gegen Geschäftsführung und Gesellschaft | [§ 222 UGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40275560/NOR40275560.html), [§ 284](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40276908/NOR40276908.html) · [Modell](AustrianLawLean/UGB/JahresabschlussGliederung.lean) |
| Jahresversammlung: über Gewinn und Entlastung beschließen, bei der GmbH auch den Abschluss feststellen | 8 Monate | Ende des Geschäftsjahrs | nicht sicher, früher handeln | AG: Zwangsstrafen gegen den Vorstand. GmbH: Spätere Beschlüsse gelten trotzdem; die Geschäftsführung kann haften | [§ 35 GmbHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12038609/NOR12038609.html), [§ 104 AktG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40275540/NOR40275540.html), [§ 258](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40216760/NOR40216760.html) · [Modell](AustrianLawLean/GmbHG/Generalversammlung34.lean) |
| Abschluss beim Firmenbuch einreichen | 9 Monate | Ende des Geschäftsjahrs | nächster Werktag, der 24.12. zählt | Zwangsstrafen gegen Geschäftsführung und Gesellschaft, immer wieder | [§ 277 UGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40275593/NOR40275593.html), [§ 283](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40275584/NOR40275584.html) · [Modell](AustrianLawLean/UGB/OffenlegungJahresabschluss.lean) |

* **Karfreitag:** Fällt der letzte Tag auf einen Karfreitag, ist nicht sicher, ob er beim Aufstellen und Einreichen rückt. Besser nicht bis dahin warten.
* **Kleine und mittelgroße Gesellschaften** dürfen weniger einreichen ([§ 278 UGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40214165/NOR40214165.html), [§ 279](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40167724/NOR40167724.html)).
* **Genossenschaft:** Auch sie hat fünf Monate für den Abschluss; die Generalversammlung beschließt darüber binnen acht Monaten ([§ 27a GenG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12160322/NOR12160322.html)).
  Beim Firmenbuch reichen nur größere Genossenschaften und solche mit Konzern ein, binnen neun Monaten
  ([§ 22 GenG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40275603/NOR40275603.html)).
* **Verein:** Fünf Monate für die Einnahmen-Ausgaben-Rechnung mit Vermögensübersicht ([§ 21 VerG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40029832/NOR40029832.html)), bei großen Vereinen
  ebenso für den Jahresabschluss ([§ 22 VerG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40167773/NOR40167773.html)).
* **Privatstiftung:** Auch sie hat fünf Monate für den Abschluss. Ins Firmenbuch kommt er nicht ([§ 18 PSG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037024/NOR12037024.html)).
* Die Fristen für die Steuererklärung stehen in der Tabelle oben.

**Beispiel:** Ihr Geschäftsjahr endet am Donnerstag, 31. Dezember 2026. Der Abschluss ist bis Montag, 31. Mai 2027, aufzustellen, die Versammlung
bis Dienstag, 31. August 2027, abzuhalten, eingereicht wird bis Donnerstag, 30. September 2027.

**In der COVID-Zeit galt länger.** Maßgebend ist der Bilanzstichtag, also der letzte Tag des Geschäftsjahrs. Für Geschäftsjahre bis 31. Dezember:

| Geschäftsjahr bis 31. Dezember | aufstellen bis | wegen der Pandemie spätestens | einreichen bis |
|---|---|---|---|
| 2019 | 2. Juni 2020 | 30. September 2020 | 31. Dezember 2020 |
| 2020 | 31. Mai 2021 | 30. September 2021 | 31. Dezember 2021 |
| 2021 | 31. Mai 2022 | 30. September 2022 | 2. Jänner 2023 |
| 2022 | 31. Mai 2023 | keine Verlängerung | 2. Oktober 2023 |

Die längere Zeit zum Aufstellen galt nur, wenn es wegen der Pandemie nicht früher ging. Endet Ihr Geschäftsjahr an einem anderen Tag:

| Bilanzstichtag | aufstellen bis | einreichen bis | Bestimmung |
|---|---|---|---|
| 22. Juni 2019 bis 13. Oktober 2019 | wie üblich, 5 Monate | 9 Monate und 40 Tage | [§ 2 1. COVID-19-JuBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221458/NOR40221458.html) · [Modell](AustrianLawLean/UGB/JahresabschlussPandemie.lean) |
| 14. Oktober 2019 bis 30. Juni 2022 | 9 Monate, wenn es wegen der Pandemie nicht früher ging | 12 Monate | [§ 3a COVID-19-GesG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40222715/NOR40222715.html), [§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40249085/NOR40249085.html) · [Modell](AustrianLawLean/UGB/JahresabschlussPandemie.lean) |
| 1. Juli 2022 bis 30. Oktober 2022 | 31. März 2023, wenn es wegen der Pandemie nicht früher ging | 30. Juni 2023 | [§ 4 COVID-19-GesG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40249085/NOR40249085.html) · [Modell](AustrianLawLean/UGB/JahresabschlussPandemie.lean) |

Seit dem Bilanzstichtag 31. Oktober 2022 gilt wieder die übliche Frist.

* **Jahresversammlung:** Sie durfte bei Bilanzstichtagen vom 22. Juli 2019 bis 30. Juni 2022 bis zwölf Monate nach dem Stichtag stattfinden, bis 31. Oktober 2022
  ist das nicht sicher ([§ 2 COVID-19-GesG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40249084/NOR40249084.html)).
* **1. bis 30. Oktober 2022:** Der 30. Juni 2023 ist kürzer als neun Monate. Ob Sie für diese Bilanzstichtage trotzdem neun Monate hatten, ist nicht sicher.

## Freie Tage und Post

* Der Tag des Ereignisses (etwa die Zustellung) zählt nicht mit: Eine Frist von Wochen endet am selben Wochentag, eine von Monaten am selben
  Datum eines späteren Monats.
* Bei Verwaltungsbehörden zählt der Postweg nicht mit: Es genügt, das Schreiben innerhalb der Frist bei der Post aufzugeben
  ([§ 33 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254631/NOR40254631.html)). Erklärungen an Vertragspartner müssen dagegen
  innerhalb der Frist ankommen, außer das Gesetz lässt das Absenden genügen, wie beim Rücktritt.
* Bei Klagen, die eine Frist wahren sollen (etwa Verjährung, Scheidung, Mietzins, Besitzstörung), zählt der Postweg mit: Die Klage muss
  innerhalb der Frist bei Gericht sein. Aufgeben genügt nicht.
* Liegt ein Schriftstück zur Abholung beim Postamt, gilt es mit dem ersten Tag der Abholfrist als zugestellt. Waren Sie abwesend und konnten
  nicht rechtzeitig davon erfahren, gilt es später als zugestellt
  ([§ 17 ZustG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40096031/NOR40096031.html)).
* Der 24. Dezember verschiebt eine Frist bei Behörden und Finanzamt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO), im Zivilprozess und bei Fristen des
  bürgerlichen Rechts nicht. Ob der Karfreitag eine Frist des bürgerlichen Rechts verschiebt, ist nicht sicher. Welche Tage wo Feiertag sind, zeigt die Seite [Feiertage](feiertage.html).

Meldefristen (Wohnsitz, Gewerbe und so weiter) sind hier nicht erfasst.

Weitere durchgerechnete Fälle: [Fristen im Alltag](fragen/fristen-im-alltag.html),
[Verjährungsfristen](fragen/verjaehrungsfristen.html), [Verwaltungsverfahren](fragen/verwaltungsverfahren.html),
[Gewährleistung und Garantie](fragen/gewaehrleistung-und-garantie-beim-konsumentenkauf.html),
[Rücktritt an freien Tagen](fragen/ruecktritt-wenn-die-frist-an-einem-freien-tag-endet.html), [Feiertage](fragen/feiertage.html).
