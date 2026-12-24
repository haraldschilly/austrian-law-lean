/-!
# Seeversicherung (§§ 845–849 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 845 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022382/NOR12022382.html
* § 846 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022383/NOR12022383.html
* § 847 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022384/NOR12022384.html
* § 848 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022385/NOR12022385.html
* § 849 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022386/NOR12022386.html
-/
namespace AustrianLawLean.UGB.FranchiseUndKriegsgefahr
namespace P845


/-- Besondere Haverei ohne Feststellungskosten. Bei Zeit- oder Mehrreiseversicherung eine Zeile je Reise nach § 757 mit positivem Versicherungswert und bereinigtem Schaden. Ausgabe ohne separat zu prüfende Kosten.
@key p845/abs1 „Besondere Havereien hat der Versicherer nicht zu ersetzen, wenn sie…“
@key p845/abs2 „Ist das Schiff auf Zeit oder auf mehrere Reisen versichert,…“ -/
def jeReise (reisen : List (Nat × Nat)) :=
  reisen.map (fun p => if 100 * p.2 > 3 * p.1 then p.2 else 0)
theorem grenze (w d : Nat) (h : 100*d ≤ 3*w) : jeReise [(w,d)] = [0] := by simp [jeReise,Nat.not_lt.mpr h]
example : jeReise [(100,3),(100,4)] = [0,4] := by decide
example : jeReise [(100,2),(100,2)] = [0,0] := by decide

end P845
namespace P846


/-- Bereits ersatzfähige Positionen nach § 834 Nr. 1 bis 3. Ausgabe als unabhängig von der Schwelle zu ersetzende Summe und getrennte Bemessungsgröße für § 845.
@key p846 „Die im § 834 unter Nr. 1 bis 3 erwähnten…“ -/
def trennung (beitraege opfer kosten besondereHaverei : Nat) :=
  (beitraege + opfer + kosten, besondereHaverei)
theorem getrennt (a b c d : Nat) : (trennung a b c d).2 = d := rfl
example : trennung 1 0 1 2 = (2,2) := rfl
example : trennung 0 0 1 0 = (1,0) := rfl

end P846
namespace P847


/-- Vertraglicher Prozentsatz als nichtnegative rationale Prozentzahl. Je Reise, Schaden ohne Ermittlungskosten und ohne die getrennt eingegebenen Posten des § 846. Positiver Wert vorausgesetzt.
@key p847 „Ist vereinbart, daß der Versicherer von bestimmten Prozenten frei sein…“ -/
def betrag (prozent : Rat) (wert schaden ausgenommen846 : Nat) :=
  ausgenommen846 + (if (schaden : Rat) * 100 > prozent * wert then schaden else 0)
theorem mindestens (p : Rat) (w d a : Nat) : a ≤ betrag p w d a := Nat.le_add_right _ _
example : betrag (5/2) 200 5 1 = 1 := by decide +kernel
example : betrag (5/2) 200 6 1 = 7 := by decide +kernel

end P847
namespace P848


/-- Vereinbarung nach Abs. 1, namentlich frei von Kriegsmolest. Erste kriegsbedingte Beeinflussung als Zeitpunkt, einschließlich Behinderung, Aufschub, Abweichung oder Verlust der freien Führung. Nur Beendigung durch diese Klausel.
@key p848/abs1 „Ist vereinbart, daß der Versicherer die Kriegsgefahr nicht übernimmt, auch…“
@key p848/abs2 „Eine Vereinbarung der im Abs. 1 bezeichneten Art wird namentlich…“ -/
def beendet (vereinbart : Bool) (ersterEinfluss : Option Nat) (jetzt : Nat) :=
  vereinbart && ersterEinfluss.any (fun t => decide (t ≤ jetzt))
theorem abEinfluss (t : Nat) : beendet true (some t) t = true := by simp [beendet, Option.any]
example : beendet true (some 3) 2 = false := by decide
example : beendet true none 10 = false := rfl

end P848
namespace P849


inductive Ursache where
  | konfiskationDurchKriegsmacht
  | nehmungBeschaedigungVernichtungPluenderungDurchKriegsschiffOderKaper
  | anhaltungReklamierungBlockadeZurueckweisungOderKriegsaufenthaltskosten
  | kriegsaufenthaltVerderbMinderungEntloeschungLagerungWeiterbefoerderung
  | sonstUnmittelbarKrieg
  | zweifel
  | andere
/-- Klausel nur für Seegefahr. Ausgabe als Endzeitpunkt und Ausschluss wegen Kriegsursache. Beispiele aus RIS NOR12022386 Abs. 1, auch kriegsbedingte Aufenthaltsfolgen. Zweifel wirken gegen die Annahme der Kriegsursache.
@key p849/abs1 „Ist vereinbart, daß der Versicherer zwar nicht die Kriegsgefahr übernimmt,…“
@key p849/abs2 „Im Zweifel wird angenommen, daß ein eingetretener Schaden durch Kriegsgefahr…“
@key p849/abs3 „Eine Vereinbarung der im Abs. 1 bezeichneten Art wird namentlich…“ -/
def folgen (regulaeresEnde : Nat) (kondemnation : Option Nat) (u : Ursache) : Nat × Bool :=
  (min regulaeresEnde (kondemnation.getD regulaeresEnde),
   match u with | .zweifel | .andere => false | _ => true)
theorem spaetestens (e : Nat) (k : Option Nat) (u : Ursache) : (folgen e k u).1 ≤ e := Nat.min_le_left _ _
example : folgen 10 (some 5) .zweifel = (5,false) := rfl
example : folgen 10 none .konfiskationDurchKriegsmacht = (10,true) := rfl

end P849

/-- Getrennte Prüfung der Sonderposten und der Schwelle bei einer Reise.
Zwei Einheiten Rettungskosten ändern die drei Prozent nicht. -/
theorem rettungskosten_und_grenze :
    let p := P846.trennung 0 0 2 3
    P847.betrag 3 100 p.2 p.1 = 2 ∧ P845.jeReise [(100,p.2)] = [0] := by decide +kernel

end AustrianLawLean.UGB.FranchiseUndKriegsgefahr
