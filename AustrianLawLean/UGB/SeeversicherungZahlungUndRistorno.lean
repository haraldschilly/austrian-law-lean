/-!
# UGB §§ 890, 891, 892, 893, 894, 895, 896, 897

RIS, Gesetzesnummer 10001702, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.UGB.SeeversicherungZahlungUndRistorno

/- § 890 · https://offenesrecht.at/#/code/einheit/11606 -/
/-! UGB § 890 · NOR12022427 · Höchstbetrag der Aufrechnung in einer gemeinsamen Geldeinheit bei sonst erfüllten Voraussetzungen. Die Gegenforderung des Versicherers gegen den Versicherungsnehmer ist nach Herkunft aufgeteilt. -/
namespace P890

/-- @key p890 „insoweit ... als sie auf der für den Versicherten genommenen Versicherung beruht“. Der sonstige Anteil bleibt außer Ansatz. -/
def grenze (entschaedigung ausVersicherung _sonstige : Nat) : Nat :=
  min entschaedigung ausVersicherung

theorem begrenzt (e v s : Nat) : grenze e v s ≤ e ∧ grenze e v s ≤ v :=
  ⟨Nat.min_le_left e v, Nat.min_le_right e v⟩
theorem fremdanteil (e v a b : Nat) : grenze e v a = grenze e v b := rfl

end P890

/- § 891 · https://offenesrecht.at/#/code/einheit/11611 -/
/-! UGB § 891 · NOR12022428 · Abtretungsbefugnis des Versicherten an Dritte und besondere Indossamentregel. Ein negatives Ergebnis der zweiten Prüfung lässt andere Übertragungsgrundlagen offen. -/
namespace P891

inductive Anspruch where
  | bereitsEingetretenerUnfall
  | kuenftig

/-- @key p891 „nicht nur die aus einem bereits eingetretenen Unfall ... sondern auch die künftigen Entschädigungsansprüche“ -/
def abtretbar : Anspruch → Bool
  | .bereitsEingetretenerUnfall | .kuenftig => true

/-- @key p891 „an Order gestellt“, „für fremde Rechnung“, „zur Gültigkeit der ersten Übertragung“ genügt das Indossament des Versicherungsnehmers. -/
def indossamentGenuegt (order363 fremd erste : Bool) : Bool :=
  order363 && fremd && erste

theorem beide (a : Anspruch) : abtretbar a = true := by cases a <;> rfl
theorem nurErste (o f : Bool) : indossamentGenuegt o f false = false := by simp [indossamentGenuegt]

end P891

/- § 892 · https://offenesrecht.at/#/code/einheit/11615 -/
/-! UGB § 892 · NOR12022429 · Vorläufige Zahlung auf die Schuld. Zeitpunkte sind geordnete Zeiteinheiten. Zweimonatsschwelle ab Unfallanzeige und vertragliche Fristberechnung werden extern kalendergerecht bestimmt. Prüfung im laufenden Zustand ohne vorgelegte Schadensberechnung oder mit entsprechend negativer Eingabe. -/
namespace P892

inductive Frist where
  | keine
  | sonstige (ablauf : Nat)
  | abBerechnung (mitteilungVorlaeufig : Option Nat) (ablaufAb : Nat → Nat)

/-- @key p892 „nicht vor dem Ablaufe“ der Zahlungsfrist. Bei Anknüpfung an die Schadensberechnung zählt die Mitteilung der „vorläufigen Ermittelung“. -/
def zeitReif (jetzt : Nat) : Frist → Bool
  | .keine => true
  | .sonstige t => decide (t ≤ jetzt)
  | .abBerechnung none _ => false
  | .abBerechnung (some m) ende => decide (m ≤ jetzt ∧ ende m ≤ jetzt)

/-- @key p892 „nach dem Ablaufe von zwei Monaten“, „ohne Verschulden ... noch nicht vorgelegt“, „mindestens zur Last fällt“. some bezeichnet den auf die Schuld anzurechnenden Betrag. -/
def zahlung (jetzt abZweiMonaten : Nat) (unverschuldetOffen : Bool)
    (minimum : Option Nat) (f : Frist) : Option Nat :=
  if decide (abZweiMonaten ≤ jetzt) && unverschuldetOffen && zeitReif jetzt f then minimum else none

theorem zuFrueh (j t : Nat) (h : j < t) (u : Bool) (m : Option Nat) (f : Frist) :
    zahlung j t u m f = none := by simp [zahlung, Nat.not_le.mpr h]
theorem keinBetrag (j t : Nat) (u : Bool) (f : Frist) :
    zahlung j t u none f = none := by simp [zahlung]

end P892

/- § 893 · https://offenesrecht.at/#/code/einheit/11619 -/
/-! UGB § 893 · NOR12022430 · Beträge nur im Umfang des Versichereranteils. Ausgabe in Dritteln der Eingabeeinheit ohne Rundung. Beide Vorschussarten werden getrennt berechnet. -/
namespace P893

inductive Fall where
  | haverei
  | aufbringung

/-- @key p893 „Der Versicherer hat“
@key p893/t0/z1 „zwei Dritteile“ der nötigen Rettungs-, Erhaltungs- oder Wiederherstellungsausgaben bei Haverei in Anrechnung auf die spätere Schuld
@key p893/t0/z2 „vollen Betrag“ der Reklameprozesskosten bei Aufbringung des Schiffes oder der Güter, „sowie sie erforderlich werden“.
Erforderlichkeit bezieht sich auf den jeweils genannten Zweck zum Prüfzeitpunkt. -/
def vorschussDrittel (fall : Fall) (erforderlich : Bool) (anteil : Nat) : Nat :=
  if erforderlich then
    match fall with
    | .haverei => 2 * anteil
    | .aufbringung => 3 * anteil
  else 0

theorem differenz (a : Nat) :
    vorschussDrittel .haverei true a + a = vorschussDrittel .aufbringung true a := by
  simp [vorschussDrittel]
  omega
theorem nichtNoetig (f : Fall) (a : Nat) : vorschussDrittel f false a = 0 := rfl

end P893

/- § 894 · https://offenesrecht.at/#/code/einheit/11212 -/
/-! UGB § 894 · NOR12022431 · Ristorno vor Anwendung des § 897. Beträge in gleicher Einheit für den betroffenen proportionalen Anteil. Ergebnis in Zweihundertsteln dieser Einheit ohne Rundung. Vereinbarte oder ortsübliche Sondergebühr extern bestimmt. -/
namespace P894

/-- @key p894/abs1 „ganz oder zu einem Teile ... aufgegeben“ oder „ohne sein Zutun“ nicht der Gefahr ausgesetzt. Für den betroffenen Teil ist Rückforderung oder Einbehalt abzüglich Gebühr möglich. -/
def grund (aufgabeDurchVersicherten nichtAusgesetzt ohneZutun : Bool) : Bool :=
  aufgabeDurchVersicherten || (nichtAusgesetzt && ohneZutun)

/-- @key p894/abs2 „einem halben Prozente“ der Versicherungssumme, unter „ein Prozent“ Prämie „in der Hälfte“ der Prämie, vorbehaltlich anderer Vereinbarung oder Ortsüblichkeit. -/
def gebuehr200 (summe praemie : Nat) (sonder200 : Option Nat) : Nat :=
  sonder200.getD (if 100 * praemie < summe then 100 * praemie else summe)

theorem hoechstensHalbePraemie (s p : Nat) : gebuehr200 s p none ≤ 100 * p := by
  simp [gebuehr200]
  split <;> omega
theorem sonderbetrag (s p x : Nat) : gebuehr200 s p (some x) = x := rfl

end P894

/- § 895 · https://offenesrecht.at/#/code/einheit/11216 -/
/-! UGB § 895 · NOR12022432 · Unwirksamkeitsgrund nach §§ 778, 786 vorab beurteilt. Ergebnis bezeichnet Rückforderung oder Einbehalt bis auf die Gebühr nach § 894, vorbehaltlich § 897. -/
namespace P895

inductive Grund where
  | interesseFehlt
  | ueberversicherung
  | keinGenannterGrund

/-- @key p895 „Mangels des versicherten Interesses“ oder „wegen Überversicherung“ unwirksam, „in gutem Glauben“ beim Abschluss durch den Versicherungsnehmer und bei fremder Rechnung auch beim Auftrag durch den Versicherten. -/
def anspruch (g : Grund) (gutAbschluss fremd gutAuftrag : Bool) : Bool :=
  match g with
  | .keinGenannterGrund => false
  | _ => gutAbschluss && (!fremd || gutAuftrag)

theorem fremdSchutz (g : Grund) (a : Bool) : anspruch g a true false = false := by
  cases g <;> simp [anspruch]
theorem eigeneRechnung (g : Grund) (a : Bool) :
    anspruch g a false true = anspruch g a false false := by cases g <;> rfl

end P895

/- § 896 · https://offenesrecht.at/#/code/einheit/11220 -/
/-! UGB § 896 · NOR12022433 · Prüft ausschließlich die Wirkung der Unverbindlichkeit auf beide zuvor getrennt ermittelten Tatbestände. Die Eingaben sind keine Aussage über die Höhe des Prämienanspruchs. -/
namespace P896

inductive Bindung where
  | verbindlich
  | anzeigepflichtVerletzt (vollePraemie : Bool)
  | sonstUnverbindlich (vollePraemie : Bool)

/-- @key p896 „Anwendung der Vorschriften der §§ 894, 895 wird dadurch nicht ausgeschlossen“ bei Unverbindlichkeit für den Versicherer, „selbst wenn“ Anspruch auf die volle Prämie bestünde.
Ausgabe bezeichnet den verbleibenden Ristornogrund vor § 897. -/
def verbleibt (nach894 nach895 : Bool) (_bindung : Bindung) : Bool :=
  nach894 || nach895

theorem keinNeuerGrund (b : Bindung) : verbleibt false false b = false := rfl
theorem unabhaengig (x y : Bool) (a b : Bindung) : verbleibt x y a = verbleibt x y b := rfl

end P896

/- § 897 · https://offenesrecht.at/#/code/einheit/11226 -/
/-! UGB § 897 · NOR12022434 · Ausschlussprüfung für einen anderweitig festgestellten Ristornogrund. Der Beginn des Gefahrentragens für den Versicherer ist rechtlich vorab zu beurteilen. -/
namespace P897

/-- @key p897 „Ein Ristorno findet nicht statt, wenn die Gefahr für den Versicherer bereits zu laufen begonnen hat.“ -/
def nachAusschluss (grund gefahrBegonnen : Bool) : Bool :=
  grund && !gefahrBegonnen

theorem sperre (g : Bool) : nachAusschluss g true = false := by simp [nachAusschluss]
theorem notwendig (g b : Bool) (h : nachAusschluss g b = true) :
    g = true ∧ b = false := by simpa [nachAusschluss] using h

end P897

end AustrianLawLean.UGB.SeeversicherungZahlungUndRistorno
