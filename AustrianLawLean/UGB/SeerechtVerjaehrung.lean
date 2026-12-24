/-!
# UGB §§ 901, 902, 903, 904, 905

RIS, Gesetzesnummer 10001702, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.UGB.SeerechtVerjaehrung

/- § 901 · https://offenesrecht.at/#/code/einheit/10392 -/
/-! UGB § 901 · NOR12022438 · Fristdauer für bereits unter § 754 Nr. 1 bis 9 eingeordnete Forderungen. Fristbeginn und Anwendbarkeit anderer Regelungen sind gesondert zu prüfen. Die geografische Zuordnung ist Eingabe. -/
namespace P901

inductive Art where
  | besatzungAusDienstOderHeuer
  | entschaedigungZusammenstossOder738
  | bergeOderHilfslohn
  | sonstige

/-- @key p901 „Die im § 754, Nr. 1 bis 9, aufgeführten Forderungen verjähren in einem Jahre.“
@key p901/t0/z1 „Entlassung jenseits des Vorgebirgs der Guten Hoffnung oder des Kap Horn“
@key p901/t0/z2 „Entschädigungsforderungen aus einem Zusammenstoße von Schiffen oder aus einem unter § 738 fallenden Ereignis“,
„Berge- oder Hilfslohn“ -/
def jahre (art : Art) (entlassungJenseits : Bool) : Nat :=
  match art with
  | .besatzungAusDienstOderHeuer => if entlassungJenseits then 2 else 1
  | .entschaedigungZusammenstossOder738 | .bergeOderHilfslohn => 2
  | .sonstige => 1

theorem fristen (art : Art) (ort : Bool) : jahre art ort = 1 ∨ jahre art ort = 2 := by
  cases art <;> cases ort <;> decide

theorem ortNurBesatzung (art : Art) (h : jahre art true ≠ jahre art false) :
    art = .besatzungAusDienstOderHeuer := by
  cases art <;> simp_all [jahre]

end P901

/- § 902 · https://offenesrecht.at/#/code/einheit/10713 -/
/-! UGB § 902 · NOR12022439 · Reichweite der Verjährung nach § 901 bei zugehörigen persönlichen Ansprüchen. § 612 bleibt gesondert anwendbar. Ein negatives Ergebnis bedeutet nur keine Erstreckung durch § 902. -/
namespace P902

inductive Gegner where
  | reeder
  | besatzungsmitglied
  | anderer
  deriving DecidableEq

/-- @key p902 „persönlichen Ansprüche“ gegen „den Reeder oder eine Person der Schiffsbesatzung“.
Vorausgesetzt wird ein bestehender persönlicher Anspruch aus demselben Sachverhalt.
„§ 612 wird hierdurch nicht berührt.“ -/
def erstreckt (nach901 : Bool) (g : Gegner) : Bool :=
  nach901 && decide (g ≠ .anderer)

theorem notwendig (b : Bool) (g : Gegner) (h : erstreckt b g = true) :
    b = true ∧ g ≠ .anderer := by simpa [erstreckt] using h

theorem gleichlauf (b : Bool) : erstreckt b .reeder = erstreckt b .besatzungsmitglied := by
  cases b <;> decide

end P902

/- § 903 · https://offenesrecht.at/#/code/einheit/10717 -/
/-! UGB § 903 · NOR12022440 · Auswahl des Fristbeginns bei rechtlich vorab zugeordneten Forderungen. Jahreszahlen sind Kalenderjahre. Sonstige Ereignisse werden symbolisch ausgegeben. Keine Berechnung des Fristendes. -/
namespace P903

inductive Forderung where
  | dienst (endjahr : Nat) (klageMoeglichUndZulaessig : Option Nat)
  | beschaedigungVerspaetungOderHavereibeitrag
  | nichtablieferung
  | besatzungsverschuldenAusserhalbZ2OhneKollisionOder738
  | kollisionOder738
  | bergeOderHilfslohn
  | sonstige

inductive Beginn where
  | jahresende (jahr : Nat)
  | auslieferung
  | geschuldeteAuslieferung
  | endeKenntnisjahrSchaden
  | endeEreignistag
  | endeAbschlusstagBergungOderHilfe
  | endeFaelligkeitsjahr
  deriving DecidableEq

/-- @key p903 „Die Verjährung beginnt“
@key p903/t0/z1 „Dienst- oder Heuerverhältnis“ und „Anstellung der Klage früher möglich und zulässig“.
Das optionale erste Klagejahr schließt bloße Vorschuß- und Abschlagsrechte aus.
@key p903/t0/z2 „mit der Auslieferung der Güter“ bzw. geschuldeter Zeitpunkt bei Nichtablieferung
@key p903/t0/z3 „Kenntnis“ vom Schaden bzw. Ereignistag bei Zusammenstoß oder § 738
@key p903/t0/z3a „Berge- und Hilfslohn“
@key p903/t0/z4 „aller anderen Forderungen“ -/
def beginn : Forderung → Beginn
  | .dienst e none => .jahresende e
  | .dienst e (some k) => .jahresende (min e k)
  | .beschaedigungVerspaetungOderHavereibeitrag => .auslieferung
  | .nichtablieferung => .geschuldeteAuslieferung
  | .besatzungsverschuldenAusserhalbZ2OhneKollisionOder738 => .endeKenntnisjahrSchaden
  | .kollisionOder738 => .endeEreignistag
  | .bergeOderHilfslohn => .endeAbschlusstagBergungOderHilfe
  | .sonstige => .endeFaelligkeitsjahr

theorem frueher (e k : Nat) (h : k < e) :
    beginn (.dienst e (some k)) = .jahresende k := by
  simp [beginn, Nat.min_eq_right (Nat.le_of_lt h)]

theorem keineVerzoegerung (e k : Nat) (h : e ≤ k) :
    beginn (.dienst e (some k)) = beginn (.dienst e none) := by
  simp [beginn, Nat.min_eq_left h]

end P903

/- § 904 · https://offenesrecht.at/#/code/einheit/10396 -/
/-! UGB § 904 · NOR12022441 · Verjährungsdauer in Jahren und jeweils maßgeblicher Fristbeginn bei vorab zugeordneten Ansprüchen. Keine Kalenderberechnung. Die gesetzlichen Anknüpfungen werden als Ereignistypen ausgegeben. -/
namespace P904

inductive Anspruch where
  | rueckgriff736
  | bodmerei
  | grosseHaverei
  | bergungsOderHilfskosten

inductive Beginn where
  | ablaufZahlungstag
  | ablaufFaelligkeitsjahr
  | ablaufAblieferungsjahr
  | ablaufBeendigungstag
  deriving DecidableEq

/-- @key p904/abs1 „Rückgriffsforderungen“, „Ablaufe des Tages“ der Zahlung,
„in einem Jahre“ einschließlich der dort genannten dinglichen und persönlichen Ansprüche
@key p904/abs2 „Ablaufe des Jahres“ der Fälligkeit bzw. Ablieferung
@key p904/abs3 „verjähren in zwei Jahren“, „Ablaufe des Tages, an welchem das Bergungs- oder Hilfeleistungswerk beendigt worden ist“ -/
def frist : Anspruch → Nat × Beginn
  | .rueckgriff736 => (1, .ablaufZahlungstag)
  | .bodmerei => (1, .ablaufFaelligkeitsjahr)
  | .grosseHaverei => (1, .ablaufAblieferungsjahr)
  | .bergungsOderHilfskosten => (2, .ablaufBeendigungstag)

theorem zweiJahreNurBergungOderHilfe (a : Anspruch) :
    (frist a).1 = 2 ↔ a = .bergungsOderHilfskosten := by
  cases a <;> simp [frist]

theorem gleicherBeginnBestimmtArt (a b : Anspruch) (h : (frist a).2 = (frist b).2) :
    a = b := by cases a <;> cases b <;> simp_all [frist]

end P904

/- § 905 · https://offenesrecht.at/#/code/einheit/10961 -/
/-! UGB § 905 · NOR12022442 · Forderungen beider Vertragsseiten aus dem Seeversicherungsvertrag. Ausgabe in Jahren mit symbolischem Beginn, ohne Kalenderrechnung. -/
namespace P905

inductive Beginn where
  | jahresendeReiseende
  | tagesendeZeitablauf
  | tagesendeVerschollenheitsfrist
  deriving DecidableEq

/-- @key p905/abs1 „in fünf Jahren“ für Versicherer und Versicherten
@key p905/abs2 „Ablaufe des Jahres“ der Reisebeendigung, bei Zeitversicherung „Ablaufe des Tages“ des Zeitendes, bei verschollenem Schiff Ende des Tages, an dem die „Verschollenheitsfrist endet“. -/
def frist (aufZeit verschollen : Bool) : Nat × Beginn :=
  (5, if verschollen then .tagesendeVerschollenheitsfrist
      else if aufZeit then .tagesendeZeitablauf else .jahresendeReiseende)

theorem dauer (z v : Bool) : (frist z v).1 = 5 := rfl
theorem vorrang (z : Bool) : frist z true = frist false true := rfl

end P905

end AustrianLawLean.UGB.SeerechtVerjaehrung
