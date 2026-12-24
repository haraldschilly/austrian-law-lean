/-!
# Seeversicherung (§§ 834–839 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 834 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022371/NOR12022371.html
* § 835 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022372/NOR12022372.html
* § 836 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022373/NOR12022373.html
* § 837 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022374/NOR12022374.html
* § 838 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022375/NOR12022375.html
* § 839 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022376/NOR12022376.html
-/
namespace AustrianLawLean.UGB.HavereiUndDispache
namespace P834


inductive Posten where
  | beitrag | aufopferung (beiFremdladungGrosseHaverei : Bool)
  | rettungOderAbwendung (notwendig zweckmaessig erfolgreich : Bool)
  | feststellung (erforderlich gedeckterSchaden : Bool)
/-- Je vorab zugeordnetem Posten. Beiträge einschließlich Eigenanteil und §§ 635,732. Hypothetische Aufopferung bei Fremdladung. Feststellungskosten für gedeckten Schaden.
@key p834 „Dem Versicherer fallen zur Last:…“
@key p834/t0/z1 „die Beiträge zur großen Haverei mit Einschluß derjenigen, welche der…“
@key p834/t0/z2 „die Aufopferungen, welche zur großen Haverei gehören würden, wenn das…“
@key p834/t0/z3 „die sonstigen zur Rettung sowie zur Abwendung größerer Nachteile notwendig…“
@key p834/t0/z4 „die zur Ermittelung und Feststellung des dem Versicherer zur Last…“ -/
def zuLasten : Posten → Bool
  | .beitrag => true
  | .aufopferung h => h
  | .rettungOderAbwendung n z _ => n || z
  | .feststellung e g => e && g
theorem erfolgEgal (n z : Bool) : zuLasten (.rettungOderAbwendung n z true) = zuLasten (.rettungOderAbwendung n z false) := rfl
example : zuLasten (.rettungOderAbwendung false true false) = true := rfl
example : zuLasten (.feststellung true false) = false := rfl

end P834
namespace P835


/-- Eigenverlust nach Dispache. none bei fehlender regulärer Grundlage. § 837 separat. Bei Ablehnung nach Ortsrecht kein Anspruch allein aus fremdem Recht.
@key p835/abs1 „In Ansehung der Beiträge zur großen Haverei und der nach…“
@key p835/abs2 „Auch kann der Versicherte, wenn der Schaden nach dem am…“ -/
def betrag (ortRichtig rechtskonform lokalHaverei _anderesRecht : Bool) (dispache _versicherungswert : Nat) : Option Nat :=
  if ortRichtig && rechtskonform then some (if lokalHaverei then dispache else 0) else none
theorem vollerBetrag (d w : Nat) : betrag true true true false d w = some d := rfl
example : betrag true true false true 80 50 = some 0 := rfl
example : betrag true true true false 80 50 = some 80 := rfl

end P835
namespace P836


/-- Beiträge nach § 835 in kausal abgegrenzten Teilbeträgen. Boolean je Teilbetrag gibt Vertragsdeckung des Unfalls an.
@key p836 „Der Versicherer haftet jedoch für die im § 835 erwähnten…“ -/
def anteil : List (Nat × Bool) → Nat
  | [] => 0
  | (n,g)::xs => (if g then n else 0) + anteil xs
theorem ohneDeckung (n : Nat) (xs : List (Nat × Bool)) : anteil ((n,false)::xs) = anteil xs := by simp [anteil]
example : anteil [(50,true),(30,false)] = 50 := rfl
example : anteil [(20,false)] = 0 := rfl

end P836
namespace P837


/-- Ergebnis je Posten als Anfechtungssperre nach Abs. 1, Abtretung bestehender Ansprüche gegen Begünstigte und Anfechtungsrecht nach Abs. 3. Nachteil durch Ortsrechtsverstoß, Verschulden durch mangelhafte Rechtswahrung.
@key p837/abs1 „Ist die Dispache von einer durch Gesetz oder Gebrauch dazu…“
@key p837/abs2 „Dem Versicherten liegt jedoch ob, die Ansprüche gegen die zu…“
@key p837/abs3 „Dagegen ist der Versicherer befugt, in allen Fällen die Dispache…“ -/
def folgen (berufen rechtswidrigerNachteil verschulden anspruchGegenBeguenstigte eigenverlustZuUnrechtAlsHaverei : Bool) :=
  (berufen && rechtswidrigerNachteil && !verschulden && !eigenverlustZuUnrechtAlsHaverei,
   anspruchGegenBeguenstigte, eigenverlustZuUnrechtAlsHaverei)
theorem vorrang (a b c d : Bool) : (folgen a b c d true).1 = false := by simp [folgen]
example : folgen true true false true false = (true,true,false) := rfl
example : folgen true true true true false = (false,true,false) := rfl

end P837
namespace P838


/-- Ordnungsgemäßes Verfahren eingeleitet. Obergrenze des Ausfalls bei geschuldeten Beiträgen. Erhalten umfasst alle Zahlungen. Rechtsweg nur soweit füglich möglich.
@key p838 „Wegen eines von dem Versicherten erlittenen, zur großen Haverei gehörenden…“ -/
def ausfall (gebuehrend erhalten : Nat) (rechtswegZumutbar rechtswegBeschritten : Bool) :=
  if rechtswegZumutbar && !rechtswegBeschritten then 0 else gebuehrend - erhalten
theorem vollBezahlt (g : Nat) (z b : Bool) : ausfall g g z b = 0 := by simp [ausfall]
example : ausfall 100 30 false false = 70 := rfl
example : ausfall 100 30 true false = 0 := rfl

end P838
namespace P839


/-- Nur unmittelbare Inanspruchnahme nach dieser Norm. Betrag ist der nach Vertrag gedeckte Gesamtschaden. none lässt andere Anspruchswege offen.
@key p839 „Ist die Einleitung des Verfahrens ohne Verschulden des Versicherten unterblieben,…“ -/
def direkt (eingeleitet verschuldet : Bool) (vertragsschaden : Nat) : Option Nat :=
  if eingeleitet || verschuldet then none else some vertragsschaden
theorem ohneVerschulden (n : Nat) : direkt false false n = some n := rfl
example : direkt true false 100 = none := rfl
example : direkt false true 100 = none := rfl

end P839

end AustrianLawLean.UGB.HavereiUndDispache
