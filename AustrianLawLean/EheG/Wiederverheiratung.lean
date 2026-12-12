import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiederverheiratung nach einer Todeserklärung (§§ 43, 44 EheG)

Quelle: Ehegesetz, Gesetzesnummer 10001871, RIS, Fassung vom 12. Dezember 2026, CC BY 4.0.

* **§ 43 EheG** (`NOR12024779`): „(1) Geht ein Ehegatte, nachdem der andere Ehegatte für tot erklärt worden ist, eine
  neue Ehe ein, so ist die neue Ehe nicht deshalb nichtig, weil der für tot erklärte Ehegatte noch lebt, es sei denn,
  daß beide Ehegatten bei der Eheschließung wissen, daß er die Todeserklärung überlebt hat. (2) Mit der Schließung der
  neuen Ehe wird die frühere Ehe aufgelöst. Sie bleibt auch dann aufgelöst, wenn die Todeserklärung aufgehoben wird.“
* **§ 44 EheG** (`NOR12024781`): „(1) Lebt der für tot erklärte Ehegatte noch, so kann sein früherer Ehegatte die
  Aufhebung der neuen Ehe begehren, es sei denn, daß er bei der Eheschließung wußte, daß der für tot erklärte Ehegatte
  die Todeserklärung überlebt hat. (2) Macht der frühere Ehegatte von dem ihm nach Abs. 1 zustehenden Recht Gebrauch und
  wird die neue Ehe aufgehoben, so kann er zu Lebzeiten seines Ehegatten aus der früheren Ehe eine neue Ehe nur mit
  diesem eingehen. Im übrigen bestimmen sich die Folgen der Aufhebung nach § 42.“
* **§ 24 EheG** (`NOR40112790`): „Eine Ehe ist nichtig, wenn ein Teil zur Zeit ihrer Schließung mit einer dritten Person
  in gültiger Ehe oder eingetragener Partnerschaft lebte.“

Die Todeserklärung selbst: `TEG/Verschollenheit.lean`; die eingetragene Partnerschaft wird nach § 13 Abs 1 EPG
schon durch den Tod oder die Todeserklärung aufgelöst (`EPG/Aufloesung.lean`).

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `EheG §43` (5 Treffer, Rechtssätze mit Text).

* **OGH RS0056361** (3Ob143/49; `ECLI:AT:OGH0002:1949:RS0056361`): »Unter "Todeserklärung" im Sinne der §§ 43 und 104
  EheG ist auch die "Beweisführung des Todes" gemäß dem § 10 des Gesetz vom 16.02.1883, RGBl 1883/20 (TEG) (nunmehr § 21
  TEG 1950) zu verstehen.« Im Modell: `rs0056361_beweisfuehrung_gleich`.
* **OGH RS0056367** (3Ob177/49; `ECLI:AT:OGH0002:1949:RS0056367`): »Die Vorschrift des § 43 Abs 2 Satz 1 EheG gilt nur
  für jene Fälle, in welchen die Todeserklärung des ersten Ehegatten wieder aufgehoben wurde.« Im Modell: Ohne
  Aufhebung der Todeserklärung entscheidet § 43 Abs 2 nicht, ob die frühere Ehe aufgelöst ist; lebt der für tot
  Erklärte, gibt `fruehereEheAufgeloest` dann `offen` aus (`fruehere_ehe_bleibt_aufgeloest`).
* **OGH RS0048144** (3Ob190/49 und weitere; `ECLI:AT:OGH0002:1949:RS0048144`, Normen `ABGB §155; EheG §43; EheG
  §104`): zur Abstammung von Kindern der Ehegattin eines für tot Erklärten (Quelle; nicht modelliert).

## Spannungen

### Der Wortlaut des § 43 Abs 2 Satz 1 EheG kennt die Aufhebung der Todeserklärung nicht als Voraussetzung, der OGH verlangt sie
**Art:** Einschränkung

**Wortlaut:** § 43 Abs 2 Satz 1 EheG: „Mit der Schließung der neuen Ehe wird die frühere Ehe aufgelöst.“ (`NOR12024779`); Satz 2: „Sie bleibt auch dann aufgelöst, wenn die Todeserklärung aufgehoben wird.“

**Rechtsprechung:** OGH 3Ob177/49, 8. 6. 1949, RS0056367 (`ECLI:AT:OGH0002:1949:RS0056367`): »Die Vorschrift des § 43 Abs 2 Satz 1 EheG gilt nur für jene Fälle, in welchen die Todeserklärung des ersten Ehegatten wieder aufgehoben wurde.« Im Entscheidungstext (RIS, 12. 12. 2026): die Ehe sei »mit dem Tage, den [der für tot Erklärte] zufolge des Erkenntnisses […] über die Todeserklärung […] nicht mehr überlebt hat, aufgelöst worden«; die Bestimmung des Abs 2, dass die frühere Ehe mit der Abschließung einer neuen Ehe aufgelöst sei, beziehe sich »offenbar nur auf jene Fälle, in welchen die Todeserklärung des ersten Ehegatten durch einen gerichtlichen Beschluß wieder aufgehoben wurde«.

**Modell:** Das Modell folgt dem Rechtssatz: Lebt der für tot Erklärte und ist die Todeserklärung nicht aufgehoben, gibt `fruehereEheAufgeloest` `offen` aus, nicht `ja` (`fruehere_ehe_bleibt_aufgeloest`, `Faelle.Verschollen.fall_ehen_ohne_aufhebung`). Dass nach der Entscheidung schon die Todeserklärung selbst die frühere Ehe mit dem vermuteten Todestag auflöst (Vermutung des § 9 Abs 1 TEG, widerleglich nach RS0075752), bildet das Modell nicht ab; `offen` ist damit vorsichtiger als die Entscheidung.

## Befunde

* **Wissen wirkt in §§ 43 und 44 verschieden (`wissen_tabelle`, `wusste_allein_kein_aufhebungsrecht`):** Wusste nur der
  wiederverheiratete Ehegatte, dass der für tot Erklärte lebt, ist die neue Ehe nach § 43 Abs 1 nicht deshalb nichtig
  (dafür müssten „beide“ es wissen), er kann sie aber nach § 44 Abs 1 nicht aufheben lassen. Wusste er es nicht, ist die
  neue Ehe geschützt und er kann ihre Aufhebung begehren, gleich was der neue Ehegatte wusste.
* **Die frühere Ehe bleibt nach Aufhebung der Todeserklärung aufgelöst, wenn nicht beide wussten
  (`fruehere_ehe_bleibt_aufgeloest`):** § 43 Abs 2; nach RS0056367 gilt Satz 1 nur, wenn die Todeserklärung aufgehoben
  wurde. Lebt der für tot Erklärte und ist die Todeserklärung (noch) nicht aufgehoben, folgt das Ergebnis nicht aus
  § 43 Abs 2, sondern hängt an der Vermutung des § 9 Abs 1 TEG und ihrer Widerlegung (RS0075752): `offen`. Wussten beide Ehegatten der neuen Ehe, dass der für tot Erklärte lebt, sagt
  der Wortlaut des Abs 2 dasselbe; die Systematik spricht dagegen: § 43 Abs 1 nimmt diesen Fall vom Schutz aus, und
  Nichtigkeit wegen Doppelehe setzt nach § 24 voraus, dass die frühere Ehe bei der Schließung der neuen noch
  „gültig“ war. Löste die neue Ehe die frühere auch dann auf, liefe die Ausnahme in Abs 1 leer. Das Modell gibt dort
  `offen` aus (Lesart; Rechtsprechung dazu nicht gesucht).
* **Nach der Aufhebung nur der frühere Ehegatte (`nach_aufhebung_nur_frueherer`):** Zu Lebzeiten des für tot Erklärten
  ist nach § 44 Abs 2 eine neue Ehe nur mit ihm möglich; danach mit jedem (im Rahmen der übrigen Ehehindernisse, nicht
  modelliert).

## Nicht modelliert

* Was die Todeserklärung allein (vor einer neuen Ehe) für die frühere Ehe bedeutet: Die §§ 43 f regeln das nicht
  ausdrücklich; nach dem Entscheidungstext zu RS0056367 löst die Todeserklärung die Ehe selbst auf (siehe Spannungen). Ob die frühere Ehe aufgelöst ist, wenn beide Ehegatten der neuen Ehe wussten, dass der für tot Erklärte
  lebt: offen (siehe Befunde).
* `Lage.fuerTotErklaerterLebt` ist ein Wert für zwei Zeitpunkte: § 43 Abs 1 meint die Eheschließung, § 44 Abs 1 das
  Begehren der Aufhebung. Stirbt der für tot Erklärte nach der neuen Eheschließung, gehen sie auseinander (nicht
  modelliert).
* Die Nichtigkeit der neuen Ehe nach den allgemeinen Regeln (Doppelehe), wenn beide wussten (`NeueEhe.nichtGeschuetzt`
  heißt nur: § 43 Abs 1 schützt nicht); die Folgen der Aufhebung nach § 42, § 104 EheG, Fristen der Aufhebungsklage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EheG.Wiederverheiratung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Worauf die Annahme des Todes beruht (RS0056361: beides ist „Todeserklärung“ im Sinn des § 43). -/
inductive Grundlage where
  /-- Todeserklärung nach §§ 2 bis 7 TEG. -/
  | todeserklaerung
  /-- Beweisführung des Todes nach § 21 TEG. -/
  | beweisfuehrungDesTodes
  deriving DecidableEq, Repr

/-- Die Lage nach der Wiederverheiratung. Alle Felder sind Tatsachen, ohne Voreinstellung. -/
structure Lage where
  /-- Todeserklärung oder Beweisführung des Todes. -/
  grundlage : Grundlage
  /-- Der für tot erklärte Ehegatte lebt noch. -/
  fuerTotErklaerterLebt : Bool
  /-- Der wiederverheiratete (frühere) Ehegatte wusste bei der Eheschließung, dass der für tot Erklärte die
      Todeserklärung überlebt hat. -/
  wiederverheirateterWusste : Bool
  /-- Der neue Ehegatte wusste es bei der Eheschließung. -/
  neuerEhegatteWusste : Bool
  deriving DecidableEq, Repr

/-- Was § 43 Abs 1 EheG zur neuen Ehe sagt. -/
inductive NeueEhe where
  /-- Der für tot Erklärte lebt nicht: Die Frage der Doppelehe stellt sich nicht. -/
  | keinFall
  /-- Die neue Ehe ist nicht deshalb nichtig, weil der für tot Erklärte lebt. -/
  | nichtNichtigDeshalb
  /-- Beide wussten es: § 43 Abs 1 schützt die neue Ehe nicht (ob sie nichtig ist, regeln andere Bestimmungen, nicht
      modelliert). -/
  | nichtGeschuetzt
  deriving DecidableEq, Repr

/-- § 43 Abs 1 EheG. -/
def neueEhe (l : Lage) : NeueEhe :=
  if !l.fuerTotErklaerterLebt then .keinFall
  else if l.wiederverheirateterWusste && l.neuerEhegatteWusste then .nichtGeschuetzt
  else .nichtNichtigDeshalb

/-- § 43 Abs 2 EheG: Die frühere Ehe ist mit der Schließung der neuen aufgelöst und bleibt es, auch wenn die
    Todeserklärung aufgehoben wird. Wussten beide Ehegatten der neuen Ehe, dass der für tot Erklärte lebt, ist das
    Ergebnis offen (Wortlaut gegen Systematik mit § 43 Abs 1 und § 24, Lesart). Nach RS0056367 gilt Abs 2 Satz 1 nur,
    wenn die Todeserklärung aufgehoben wurde (`todeserklaerungAufgehoben`): Lebt der für tot Erklärte und ist sie nicht
    aufgehoben, ist das Ergebnis offen (Vermutung des § 9 Abs 1 TEG und ihre Widerlegung, nicht modelliert). Ist er
    tatsächlich tot, ist die Ehe aufgelöst. -/
def fruehereEheAufgeloest (l : Lage) (todeserklaerungAufgehoben : Bool) : Wertung :=
  if l.fuerTotErklaerterLebt && l.wiederverheirateterWusste && l.neuerEhegatteWusste then .offen
  else if l.fuerTotErklaerterLebt && !todeserklaerungAufgehoben then .offen
  else .ja

/-- § 44 Abs 1 EheG: Kann der frühere (wiederverheiratete) Ehegatte die Aufhebung der neuen Ehe begehren? -/
def aufhebungBegehrbar (l : Lage) : Bool := l.fuerTotErklaerterLebt && !l.wiederverheirateterWusste

/-- § 44 Abs 2 EheG: Nach der Aufhebung der neuen Ehe kann der frühere Ehegatte zu Lebzeiten des für tot Erklärten eine
    neue Ehe nur mit diesem eingehen (`mitFrueherem`); ist dieser gestorben, steht § 44 Abs 2 nicht entgegen. -/
def neueEheNachAufhebungMoeglich (fuerTotErklaerterLebt mitFrueherem : Bool) : Bool :=
  !fuerTotErklaerterLebt || mitFrueherem

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (Wissen, alle Fälle):** Für alle Belegungen, wenn der für tot Erklärte lebt: § 43 Abs 1 schützt die neue Ehe
    genau dann nicht, wenn beide wussten; § 44 Abs 1 gibt das Aufhebungsrecht genau dann, wenn der wiederverheiratete
    Ehegatte nicht wusste. -/
theorem wissen_tabelle (g : Grundlage) (w n : Bool) :
    neueEhe ⟨g, true, w, n⟩ = (if w && n then .nichtGeschuetzt else .nichtNichtigDeshalb) ∧
    aufhebungBegehrbar ⟨g, true, w, n⟩ = !w := by
  cases w <;> cases n <;> exact ⟨rfl, rfl⟩

/-- **Satz (nur der Wiederverheiratete wusste):** Die neue Ehe ist nicht deshalb nichtig, aber er kann ihre Aufhebung
    nicht begehren. -/
theorem wusste_allein_kein_aufhebungsrecht (g : Grundlage) :
    neueEhe ⟨g, true, true, false⟩ = .nichtNichtigDeshalb ∧ aufhebungBegehrbar ⟨g, true, true, false⟩ = false := by
  cases g <;> decide

/-- **Beispiel (jeder Ausgang von `neueEhe`):** Lebt der für tot Erklärte nicht: kein Fall; beide wussten: nicht
    geschützt; keiner wusste: nicht nichtig und Aufhebung begehrbar. -/
theorem neueEhe_beispiele :
    neueEhe ⟨.todeserklaerung, false, true, true⟩ = .keinFall ∧
    neueEhe ⟨.todeserklaerung, true, true, true⟩ = .nichtGeschuetzt ∧
    neueEhe ⟨.todeserklaerung, true, false, false⟩ = .nichtNichtigDeshalb ∧
    aufhebungBegehrbar ⟨.todeserklaerung, true, false, true⟩ = true ∧
    aufhebungBegehrbar ⟨.todeserklaerung, false, false, false⟩ = false := by
  decide

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (§ 43 Abs 2 mit RS0056367):** Für jede Lage, in der nicht beide Ehegatten der neuen Ehe vom Überleben
    wussten, bleibt die frühere Ehe nach Aufhebung der Todeserklärung aufgelöst; wussten beide, ist es offen; lebt der
    für tot Erklärte und ist die Todeserklärung nicht aufgehoben, ist es offen. -/
theorem fruehere_ehe_bleibt_aufgeloest (l : Lage) (b : Bool)
    (h : (l.fuerTotErklaerterLebt && l.wiederverheirateterWusste && l.neuerEhegatteWusste) = false) :
    fruehereEheAufgeloest l true = .ja ∧ fruehereEheAufgeloest ⟨l.grundlage, true, true, true⟩ b = .offen ∧
      fruehereEheAufgeloest ⟨l.grundlage, true, false, false⟩ false = .offen := by
  simp [fruehereEheAufgeloest, h]

/-- **Satz (§ 44 Abs 2):** Zu Lebzeiten des für tot Erklärten nur mit ihm, danach ohne diese Schranke. -/
theorem nach_aufhebung_nur_frueherer :
    neueEheNachAufhebungMoeglich true false = false ∧ neueEheNachAufhebungMoeglich true true = true ∧
    neueEheNachAufhebungMoeglich false false = true := by
  decide

/-- **Satz (RS0056361, ausgewiesen):** Der Satz folgt unmittelbar aus den Definitionen (`Lage.grundlage` geht in keine
    Rechtsfolge ein); er hält fest, dass das Modell dem Rechtssatz folgt. Für die Rechtsfolgen der §§ 43, 44 macht es keinen Unterschied, ob der Tod durch
    Todeserklärung oder durch Beweisführung des Todes angenommen wurde. -/
theorem rs0056361_beweisfuehrung_gleich (l b w n : Bool) :
    neueEhe ⟨.todeserklaerung, l, w, n⟩ = neueEhe ⟨.beweisfuehrungDesTodes, l, w, n⟩ ∧
    aufhebungBegehrbar ⟨.todeserklaerung, l, w, n⟩ = aufhebungBegehrbar ⟨.beweisfuehrungDesTodes, l, w, n⟩ ∧
    fruehereEheAufgeloest ⟨.todeserklaerung, l, w, n⟩ b = fruehereEheAufgeloest ⟨.beweisfuehrungDesTodes, l, w, n⟩ b :=
  ⟨rfl, rfl, rfl⟩

end AustrianLawLean.EheG.Wiederverheiratung
