/-!
# UGB §§ 813, 814, 815, 816, 817, 818, 819, 820, 821, 822

RIS, CC BY 4.0. Mit KI erstellte GraphOS-Teilmodelle.
Die Beispiele prüfen einzelne Rechtsfolgen unter den angegebenen Annahmen.
* § 813 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022350/NOR12022350.html
* § 814 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022351/NOR12022351.html
* § 815 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022352/NOR12022352.html
* § 816 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022353/NOR12022353.html
* § 817 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022354/NOR12022354.html
* § 818 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022355/NOR12022355.html
* § 819 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022356/NOR12022356.html
* § 820 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022357/NOR12022357.html
* § 821 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022358/NOR12022358.html
* § 822 · https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022359/NOR12022359.html
-/
namespace AustrianLawLean.UGB.ReiseaenderungUndGefahren

namespace P813
/-- Zieländerung ab Umsetzung auch vor Weggabelung. Prüfung für anschließende Unfälle. Zurechnung umfasst Auftrag und Zustimmung.
@key p813/abs1 „Wird statt der versicherten Reise, bevor die Gefahr für den Versicherer zu…“
@key p813/abs2 „Wird die versicherte Reise verändert, nachdem die Gefahr für den Versicherer zu…“
@key p813/abs3 „Die Reise ist verändert, sobald der Entschluß, sie nach einem anderen Bestimmungshafen…“ -/
def deckung (umgesetzt vorBeginn schiffOderFracht zurechenbar gedeckterNotfall : Bool) := !umgesetzt || (if vorBeginn then !schiffOderFracht && !zurechenbar else !zurechenbar || gedeckterNotfall)
theorem fall1 : deckung true true true false false = false := by decide +kernel
theorem fall2 : deckung true false true true true = true := by decide +kernel
end P813

namespace P814
/-- Ausschluss für spätere Unfälle nach zurechenbarer Gefahränderung einschließlich Verzug und Abweichung. Humanitätsgebot nur bei dadurch erzwungener Wegabweichung.
@key p814/abs1 „Wenn von dem Versicherten oder in dessen Auftrag oder mit dessen Zustimmung…“
@key p814/abs2 „Diese Wirkung tritt jedoch nicht ein:…“
@key p814/abs2/z1 „wenn anzunehmen ist, daß die Vergrößerung oder Veränderung der Gefahr keinen Einfluß…“
@key p814/abs2/z2 „wenn die Vergrößerung oder Veränderung der Gefahr, nachdem die Gefahr für den…“
@key p814/abs2/z3 „wenn der Schiffer zu der Abweichung von dem Wege durch das Gebot…“ -/
def ausschluss (zurechenbar einflussUnmoeglich nachBeginn gedeckterNotfall humanitaetsabweichung : Bool) := zurechenbar && !einflussUnmoeglich && !(nachBeginn && gedeckterNotfall) && !humanitaetsabweichung
theorem fall1 : ausschluss true false true false false = true := by decide +kernel
theorem fall2 : ausschluss true false true true false = false := by decide +kernel
theorem fall3 : ausschluss true false false false true = false := by decide +kernel
end P814

namespace P815
/-- Bloße Benennung des Schiffers begründet keine Zusage. Eine anderweitige Zusage ist getrennt zu ermitteln.
@key p815 „Wird bei dem Abschlusse des Vertrags der Schiffer bezeichnet, so ist in…“ -/
def bindung (_benannt sonstigeZusage : Bool) := sonstigeZusage
theorem fall1 : bindung true false = false := by decide +kernel
theorem fall2 : bindung false true = true := by decide +kernel
theorem benennungAllein (b : Bool) : bindung b false = false := rfl
end P815

namespace P816
/-- Güter, je Transportabschnitt. Ausnahme für anderweitige Weiterbeförderung nach Gefahrbeginn ohne Auftrag und Zustimmung oder infolge gedeckten Unfalls.
@key p816 „Bei der Versicherung von Gütern haftet der Versicherer für keinen Unfall, soweit…“ -/
def zulaessig (bestimmt begonnen auftrag zustimmung gedeckterUnfall : Bool) := bestimmt || (begonnen && ((!auftrag && !zustimmung) || gedeckterUnfall))
theorem fall1 : zulaessig false true false false false = true := by decide +kernel
theorem fall2 : zulaessig false true false true false = false := by decide +kernel
theorem fall3 : zulaessig false true true true true = true := by decide +kernel
end P816

namespace P817
/-- Nur Ausschluss bei unbenannten Schiffen für Unfälle der betroffenen abgeladenen Güter. Mitteilung bei Kenntnis des konkreten Schiffs.
@key p817/abs1 „Bei der Versicherung von Gütern ohne Bezeichnung des Schiffes oder der Schiffe…“
@key p817/abs2 „Im Falle der Nichterfüllung dieser Verpflichtung haftet der Versicherer für keinen Unfall,…“ -/
def ausgeschlossen (unbenannt nachricht sofortMitgeteilt : Bool) := unbenannt && nachricht && !sofortMitgeteilt
theorem fall1 : ausgeschlossen true true false = true := by decide +kernel
theorem fall2 : ausgeschlossen true false false = false := by decide +kernel
end P817

namespace P818
/-- Anzeigeauslöser und maximaler Abzug bei unterbliebener rechtzeitiger Meldung. Hypothetische rechtzeitige Leistung vorgegeben.
@key p818 „Jeder Unfall ist, sobald der Versicherungsnehmer oder der Versicherte, wenn dieser von…“ -/
def abzug (nehmerInformiert versicherterInformiert kenntVersicherung rechtzeitig : Bool) (betrag hypothetisch : Nat) := if (nehmerInformiert || (versicherterInformiert && kenntVersicherung)) && !rechtzeitig then betrag - hypothetisch else 0
theorem fall1 : abzug true false false false 80 60 = 20 := by decide +kernel
theorem fall2 : abzug false true false false 80 60 = 0 := by decide +kernel
end P818

namespace P819
/-- Verhaltenspflichten bei Unfall. Rettung und Abwendung jeweils im tunlichen Umfang beurteilt, Rücksprache soweit tunlich vorher.
@key p819/abs1 „Der Versicherte ist verpflichtet, wenn sich ein Unfall zuträgt, sowohl für die…“
@key p819/abs2 „Er hat jedoch, wenn tunlich, über die erforderlichen Maßregeln vorher mit dem…“ -/
def erfuellt (rettung abwendung rueckspracheTunlich vorherBefragt : Bool) := rettung && abwendung && (!rueckspracheTunlich || vorherBefragt)
theorem fall1 : erfuellt true true true false = false := by decide +kernel
theorem fall2 : erfuellt true true false false = true := by decide +kernel
end P819

namespace P820
/-- Allgemeine Gefahrtragung für Schiff oder Ladung. Besondere Unfallarten und Ausschlussgründe extern klassifiziert. Bloßes Drittverschulden bei Seeunfall schließt nicht aus.
@key p820/abs1 „Der Versicherer trägt alle Gefahren, denen Schiff oder Ladung während der Dauer…“
@key p820/abs2 „Er trägt insbesondere:…“
@key p820/abs2/z1 „die Gefahr der Naturereignisse und der sonstigen Seeunfälle, auch wenn diese durch…“
@key p820/abs2/z2 „die Gefahr des Krieges und der Verfügungen von hoher Hand;…“
@key p820/abs2/z3 „die Gefahr des auf Antrag eines Dritten angeordneten, von dem Versicherten nicht…“
@key p820/abs2/z4 „die Gefahr des Diebstahls sowie die Gefahr des Seeraubs, der Plünderung und…“
@key p820/abs2/z5 „die Gefahr der Verbodmung der versicherten Güter zur Fortsetzung der Reise oder…“
@key p820/abs2/z6 „die Gefahr der Unredlichkeit oder des Verschuldens einer Person der Schiffsbesatzung, sofern…“
@key p820/abs2/z7 „die Gefahr des Zusammenstoßes von Schiffen, und zwar ohne Unterschied, ob der…“ -/
def grunddeckung (exponiert innerhalb gesetzAusnahme vertragAusnahme _drittverschulden : Bool) := exponiert && innerhalb && !gesetzAusnahme && !vertragAusnahme
theorem fall1 : grunddeckung true true false false true = true := by decide +kernel
theorem fall2 : grunddeckung true true false true false = false := by decide +kernel
end P820

namespace P821
/-- Teilmodell Nr. 3 bei Gütern oder Fracht. Nur der durch ungewöhnliche Verzögerung infolge gedeckten Unfalls verursachte Anteil des an sich ausgeschlossenen Schadens wird ersetzt.
@key p821 „Dem Versicherer fallen die nachstehend bezeichneten Schäden nicht zur Last:…“
@key p821/t0/z1 „bei der Versicherung von Schiff oder Fracht:…“
@key p821/t0/z2 „bei einer auf das Schiff sich beziehenden Versicherung:…“
@key p821/t0/z3 „bei einer auf Güter oder Fracht sich beziehenden Versicherung der Schaden, welcher…“
@key p821/t0/z4 „der Schaden, welcher von dem Versicherten vorsätzlich oder fahrlässig verursacht wird; der…“
@key p821/t0/z5 „bei der Versicherung von Gütern oder imaginärem Gewinn der Schaden, welcher von…“ -/
def verzoegerungsanteil (ungewoehnlich gedeckterUnfall : Bool) (schaden kausal : Nat) := if ungewoehnlich && gedeckterUnfall then min schaden kausal else 0
theorem fall1 : verzoegerungsanteil true true 80 30 = 30 := by decide +kernel
theorem fall2 : verzoegerungsanteil true false 80 30 = 0 := by decide +kernel
end P821

namespace P822
/-- Ersatzpflicht unabhängig von Drittanspruch. Ausgabe als unmittelbare Inanspruchnahme, erforderliche Hilfe und angemessene Sicherung auf Kosten des Versicherers.
@key p822 „Die Verpflichtung des Versicherers zum Ersatz eines Schadens tritt auch dann ein,…“ -/
def folgen (gedeckt drittanspruch hilfeNoetig : Bool) := (gedeckt,drittanspruch && hilfeNoetig,drittanspruch)
theorem fall1 : folgen true true true = (true,true,true) := by decide +kernel
theorem fall2 : folgen true false false = (true,false,false) := by decide +kernel
end P822

end AustrianLawLean.UGB.ReiseaenderungUndGefahren
