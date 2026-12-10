import AustrianLawLean.Pruefungen.Mietvertragscheck
open AustrianLawLean.Pruefungen.Mietvertragscheck

-- Derselbe Vertrag wie im Beispiel, aber fünf Jahre befristet und mit 600 Euro Hauptmietzins:
def meinVertrag : Vertrag :=
  { beispielVertrag with
    dauer := some (.befristet 60 true 24 3)
    zins := zinsAltbauWien 60000 }

-- Der Prüfbericht als Text:
#eval IO.println (bericht "Mein Vertrag" meinVertrag)

-- Die Zahl der Befunde, von Lean nachgerechnet und bewiesen:
example : (befunde meinVertrag).length = 13 := by decide
