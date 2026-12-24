/-!
# Seeversicherung, Klauseln und Strandung (§§ 850–853 UGB)

RIS, UGB (10001702), CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
* § 850 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022387/NOR12022387.html
* § 851 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022388/NOR12022388.html
* § 852 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022389/NOR12022389.html
* § 853 UGB, https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12022390/NOR12022390.html
-/
namespace AustrianLawLean.UGB.StrandungUndKlauseln
namespace P850


/-- @key p850/abs1 „für behaltene Ankunft“ am „gebräuchlichen oder gehörigen Platze“ im Bestimmungshafen. -/
def gefahrEndet (zielort platz geankert befestigt : Bool) :=
  zielort && platz && (geankert || befestigt)

inductive Posten where
  | schiff (total abandon unfallverkaufVorZielWegenReparaturunfaehigkeitOderUnwuerdigkeit : Bool)
  | gueter (unfallbedingteNichtankunft : Bool)
  | beitragOpferKosten834

/-- @key p850/abs2/z1 „Totalverlust“, Abandon oder qualifizierter Verkauf vor Ziel
@key p850/abs2/z2 „Güter oder ein Teil ... infolge eines Unfalls“ nicht angekommen, auch bei Unfallverkauf. Angekommene beschädigte Teile und deren Beschädigungsfolgen sind ausgeschlossen.
@key p850/abs3 „in keinem Falle“ Positionen nach § 834.
Nur Klauselprüfung je Schadenposten, übrige Deckung separat. -/
def zugelassen : Posten → Bool
  | .schiff t a v => t || a || v
  | .gueter fehlt => fehlt
  | .beitragOpferKosten834 => false

theorem platzNoetig (z a b : Bool) : gefahrEndet z false a b = false := by simp [gefahrEndet]
theorem ohneTotalOderAbandon (v : Bool) : zugelassen (.schiff false false v) = v := by simp [zugelassen]
example : gefahrEndet true true false true = true := rfl
example : zugelassen (.gueter false) = false := rfl
example : zugelassen .beitragOpferKosten834 = false := rfl

end P850

namespace P853


inductive Ausgang where
  | fest
  | wiederFlott (ungewoehnlicheMassnahmenNoetig aussergewoehnlicheFlutUrsache erheblicherRumpfschadenVorherDurchFestgeraten : Bool)

/-- @key p853 „unter nicht gewöhnlichen Verhältnissen“ auf Grund festgeraten und nicht wieder flott
@key p853/t0/z1 „ungewöhnlicher Maßregeln“ oder „ungewöhnlich hohen Flut“
@key p853/t0/z2 „erheblichen Schaden am Schiffskörper“ durch Festgeraten vor Wiederflottwerden.
Erste Eingabe umfasst Festgeraten und ungewöhnliche Verhältnisse gemeinsam. -/
def strandung (festUnterUngewoehnlichenUmstaenden : Bool) (a : Ausgang) : Bool :=
  festUnterUngewoehnlichenUmstaenden && match a with
    | .fest => true
    | .wiederFlott m f s => m || f || s

theorem voraussetzung (a : Ausgang) : strandung false a = false := rfl
theorem gewoehnlicheMittel (s : Bool) : strandung true (.wiederFlott false false s) = s := by simp [strandung]
example : strandung true .fest = true := rfl
example : strandung true (.wiederFlott false false false) = false := rfl
example : strandung true (.wiederFlott false true false) = true := rfl
example : strandung true (.wiederFlott false false true) = true := rfl

end P853

namespace P851


inductive Ereignis where
  | grund (ungewoehnlichFest : Bool) (ausgang : P853.Ausgang)
  | kentern | sinken | rumpfbruch | scheitern | seeunfallReparaturunfaehig | sonstig

/-- @key p851/abs1 „frei von Beschädigung außer im Strandungsfall“ einschließlich „Kentern, Sinken, Zerbrechen des Rumpfes, Scheitern“ und reparaturunfähig machender Seeunfälle. Nur betreffendes Schiff oder Leichterfahrzeug. -/
def qualifiziert : Ereignis → Bool
  | .grund u a => P853.strandung u a
  | .sonstig => false
  | _ => true

inductive Ursache where
  | erwiesen | moeglichNichtWiderlegt | ausgeschlossenOderWiderlegt

inductive Art where
  | beschaedigung (ereignis : Ereignis) (ursache : Ursache) (schaden wert : Nat)
  | sonstOhneBeschaedigung
  | beitrag834Nr124
  | kosten834Nr3 (abwendungGedecktenVerlusts : Bool)
  | feuerOhneSelbstentzuendungOderDessenLoeschung
  | beschiessen

/-- @key p851/abs1 „aus einer Beschädigung“ umfasst auch deren Verlustfolgen
@key p851/abs2 „drei Prozent ... übersteigende“ Beschädigung mit Kausalitätsvermutung bei möglicher Folge
@key p851/abs3 „als wenn der Vertrag ohne die Klausel abgeschlossen wäre“ und Sonderregeln für § 834
@key p851/abs4 „ohne Selbstentzündung durch Feuer“ oder dessen Löschung oder Beschießen.
Je Posten. Maßgebliche Beträge nach § 845 und positiver Versicherungswert vorausgesetzt. Grunddeckung berücksichtigt alle übrigen Regeln. -/
def haftung (grunddeckung : Bool) : Art → Bool
  | .beitrag834Nr124 => true
  | .kosten834Nr3 gedeckt => gedeckt
  | .beschaedigung e u s w => grunddeckung && qualifiziert e &&
      (match u with | .ausgeschlossenOderWiderlegt => false | _ => true) &&
      decide (100 * s > 3 * w)
  | _ => grunddeckung

theorem grenze (g : Bool) (e : Ereignis) (u : Ursache) (s w : Nat) (h : 100*s ≤ 3*w) :
    haftung g (.beschaedigung e u s w) = false := by simp [haftung,Nat.not_lt.mpr h]
theorem widerlegt (g : Bool) (e : Ereignis) (s w : Nat) :
    haftung g (.beschaedigung e .ausgeschlossenOderWiderlegt s w) = false := by simp [haftung]
example : haftung true (.beschaedigung .kentern .erwiesen 3 100) = false := by decide
example : haftung true (.beschaedigung (.grund true .fest) .moeglichNichtWiderlegt 4 100) = true := by decide
example : haftung true (.beschaedigung .sonstig .erwiesen 4 100) = false := by decide
example : haftung true .beschiessen = true := rfl
example : haftung true (.kosten834Nr3 false) = false := rfl

end P851

namespace P852


/-- @key p852 „frei von Bruch außer im Strandungsfall“ und „für Bruch insoweit ... als er nach § 851 für Beschädigung aufzukommen hat“.
Je Posten. Bruchfolgen als Beschädigungsfall, Sonderfälle wie Beschießen über die eigene Fallart des § 851. Andere Schäden ohne Bruch bleiben bei der Grunddeckung. -/
inductive Posten where
  | bruch (ereignis : P851.Ereignis) (ursache : P851.Ursache) (schaden wert : Nat)
  | ohneBruch
  | sonderfall (art : P851.Art)

/-- @key p852 „Vorschriften des § 851“ mit Bruch als Klauselrisiko.
Sonderfall nur für die nicht als gewöhnlicher Beschädigungsfall einzuordnenden Positionen der Abs. 3 und 4. -/
def haftung (g : Bool) : Posten → Bool
  | .bruch e u s w => P851.haftung g (.beschaedigung e u s w)
  | .ohneBruch => g
  | .sonderfall a => P851.haftung g a

theorem grenze (g : Bool) (e : P851.Ereignis) (u : P851.Ursache) (s w : Nat) (h : 100*s ≤ 3*w) :
    haftung g (.bruch e u s w) = false := P851.grenze g e u s w h
theorem ohneBruch (g : Bool) : haftung g .ohneBruch = g := rfl
example : haftung true (.bruch .sinken .erwiesen 3 100) = false := by decide
example : haftung true (.bruch .sinken .erwiesen 4 100) = true := by decide
example : haftung true (.bruch .sinken .ausgeschlossenOderWiderlegt 4 100) = false := by decide

end P852


/-- Trotz gewöhnlicher Maßnahmen kann ein bereits zuvor durch das Festgeraten
eingetretener erheblicher Rumpfschaden die Strandung begründen. -/
theorem bruch_nach_festgeraten :
    P852.haftung true (.bruch (.grund true (.wiederFlott false false true))
      .moeglichNichtWiderlegt 4 100) = true := by decide +kernel

end AustrianLawLean.UGB.StrandungUndKlauseln
