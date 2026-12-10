import AustrianLawLean.ABGB.Auslegung

/-!
# Befundarten als Lean-Aussagen: Widerspruch, Lücke, Leerlauf, Redundanz, Mehrdeutigkeit, Verweis ins Leere, Zirkelverweis, Schwellensprung

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist reine Logik. Es liefert die Sprache, in der die Befunde der Bibliothek
(bisher Prosa unter `## Befunde` in den Dateiköpfen und auf `site/befunde.md`) maschinell eine Art bekommen. Das Register
`Befunde.Register` hängt echte Befunde der Module an diese Arten.

## Die Idee und woher sie stammt

Die Plattform Offenes Recht (offenesrecht.at) definiert in einem gemeinsamen Basismodul die Arten von Befunden als Lean-Aussagen. Ein Befund
gilt dort als „formal belegt“, wenn ein Satz dieser Form ohne Beweislücke und nur mit den Standardannahmen von Lean bewiesen ist (Stand 10. 12. 2026,
siehe `site/verwandte.md`, Abschnitt „Offenes Recht (Österreich)“; das Basismodul steht in der öffentlichen Anleitung der API, Abschnitt basis_module).
**Was gleich ist:** `Widerspruch`, `Befund.Luecke` und `Leerlauf` haben dieselben Namen und dieselbe Form wie im Basismodul von Offenes Recht (dort
heißt der Typ der Regel „Regel“, hier `Rechtsregel`). `Redundanz` heißt gleich, ist anders geschrieben (dort mit „≠ none“) und gleichwertig
(`redundanz_iff_basis`). **Was eigen ist:** `Mehrdeutigkeit`, `VerweisInsLeere`, `ToterVerweis`, `TeilweiseLeer` und `Zirkelverweis` (Offenes Recht nennt
Mehrdeutigkeit, Zirkelverweis und toten Verweis als Arten, definiert sie im Basismodul aber nicht) und `Schwellensprung` (dort „Grenzbelastungsfalle“ mit einem Schritt von 100 Cent und ohne Höhe; hier ein Cent und eine Höhe in Cent). Dadurch
werden unsere Befunde typisiert und mit denen von Offenes Recht vergleichbar.

## Was jede Art bedeutet (`Widerspruch`, `Befund.Luecke`, `Leerlauf`, `Redundanz`, `Mehrdeutigkeit`, `VerweisInsLeere`, `Zirkelverweis`, `Schwellensprung`)

Eine **Regel** (`Rechtsregel`) ordnet einem Sachverhalt eine Rechtsfolge zu oder nichts (`none`). Auf dieser Grundlage:

* **`Widerspruch`**: Zwei Regeln ordnen demselben Sachverhalt unvereinbare Rechtsfolgen an. Was unvereinbar heißt, ist ein Parameter.
* **`Befund.Luecke`**: Ein Sachverhalt, den das Recht erfassen will, fällt unter keine der Regeln. Was das Recht erfassen will, ist ein Parameter.
* **`Leerlauf`**: Die Regel ordnet bei keinem Sachverhalt etwas an.
* **`Redundanz`**: Wo die erste Regel etwas anordnet, ordnet die zweite dasselbe an; die erste ist neben der zweiten entbehrlich.
* **`Mehrdeutigkeit`**: Zwei Lesarten derselben Stelle gehen für mindestens einen Fall verschieden aus. Passt zu `ABGB.Auslegung.Lesart`
  (`mehrdeutigkeit_lesart_iff`).
* **`VerweisInsLeere`**: Ein Verweis zeigt an einem Stichtag auf eine Stelle, die dann nicht besteht oder nicht gilt. „Besteht am Stichtag“ ist ein
  Parameter. `ToterVerweis` heißt: an keinem Stichtag; `TeilweiseLeer`: an manchen ja, an manchen nein.
* **`Zirkelverweis`**: Eine Stelle verweist über eine Kette von Verweisen auf sich selbst.
* **`Schwellensprung`**: Ein Cent mehr Bemessungsgrundlage lässt netto mindestens `hoehe` Cent weniger. Die Grenzbelastung (ein Cent mehr, netto weniger)
  ist der Fall `hoehe = 1`.

Dazu die Aufzählung `Befundart` (die neun Arten von Offenes Recht, mit `sonstiges`), die Struktur `Befund.Eintrag` (Art, Titel, Normen, Modul, Name des
belegenden Satzes, Meldung von Offenes Recht) und `BelegterEintrag` (ein Eintrag samt Aussage und Beweis der Aussage).

## Was die Arten **nicht** bedeuten

* **Ein Befund über das Modell ist kein Fehler des Gesetzes.** Ob eine Mehrdeutigkeit, Lücke oder ein Widerspruch ein Mangel des Gesetzes ist, entscheidet
  kein Beweis, sondern die Auslegung, die Rechtsprechung und der Gesetzgeber. Die Aussagen hier sind Aussagen über das **Modell**: über die
  Lesarten, Regeln und Parameter, die ein Modul festlegt. Stimmt das Modul mit dem Gesetz nicht überein, ist der Befund ein Befund über die Übersetzung.
  Offenes Recht sagt das ebenso: Ein Fehler der Codierung ist kein Fehler im Gesetz.
* **Ein Widerspruch zweier Regeln ist ein beweisbarer Satz, kein Widerspruch der Logik.** `Widerspruch` ist eine Aussage der Form „es gibt einen Sachverhalt mit
  unvereinbaren Rechtsfolgen“, die bewiesen wird wie jede andere. Das Modell bleibt dabei widerspruchsfrei (sonst ließe sich nichts mehr
  unterscheiden); es zeigt, dass zwei Normen (oder zwei Kollisionsregeln) zusammen keine einheitliche Antwort geben.
* **„Belegt“ heißt nur: bewiesen.** Ein Eintrag im Register mit Beweis sagt, dass die Aussage in der Form der Art bewiesen ist, nicht, dass sie die Rechtslage richtig
  beschreibt. Gilt ein Satz nur unter Annahmen des Moduls (etwa einem Werktagsbegriff), steht das im Eintrag des Registers.
* **Keine Rangfolge der Arten und keine Vollständigkeit:** Die Arten schließen sich nicht aus (eine Lücke kann zugleich eine Mehrdeutigkeit sein), und dass ein
  Modul keinen Befund einer Art hat, belegt nicht, dass es keinen gibt.

## Befunde über die Arten (bewiesen)

* **Widerspruch** (`widerspruch_symm`, `widerspruch_mono`, `kein_widerspruch_bei_leerlauf`, `redundanz_kein_widerspruch`): Mit symmetrischem `unvereinbar` ist `Widerspruch`
  symmetrisch; ein schwächeres `unvereinbar` macht ihn nur leichter wahr; mit einer leerlaufenden Regel gibt es nie einen; mit einer Regel, neben der die andere
  `Redundanz` ist, gibt es ihn nie, wenn nichts mit sich selbst unvereinbar ist.
* **Lücke** (`luecke_nil_iff`, `luecke_antitone`, `luecke_cons_leerlauf`, `luecke_mono_erfasst`): Ohne Regeln besteht eine Lücke, sobald es einen erfassten Sachverhalt
  gibt; mehr Regeln können Lücken nur schließen; eine leerlaufende Regel schließt keine.
* **Redundanz** (`redundanz_refl`, `redundanz_trans`, `leerlauf_redundant`, `redundanz_antisymm`, `redundanz_iff_basis`): reflexiv und transitiv; die Regel, die nie etwas
  anordnet, ist neben jeder Regel redundant; wechselseitig redundante Regeln sind gleich; die Form ist gleichwertig mit der von Offenes Recht.
* **Mehrdeutigkeit** (`mehrdeutigkeit_irrefl`, `mehrdeutigkeit_symm`, `nicht_mehrdeutig_iff`, `mehrdeutigkeit_dreieck`, `mehrdeutigkeit_lesart_iff`,
  `echtEnger_mehrdeutig`): irreflexiv, symmetrisch; keine Mehrdeutigkeit heißt Gleichheit der Lesarten;
  eine dritte Lesart ist zu mindestens einer von zwei mehrdeutigen Lesarten mehrdeutig; zwei `ABGB.Auslegung.Lesart` sind mehrdeutig genau dann, wenn sie verschieden sind.
* **Verweis ins Leere** (`toter_verweis_iff`, `teilweise_leer_nicht_tot`, `tot_nicht_teilweise_leer`, `verweis_ins_leere_gdw_nicht_bestehend`) und **Zirkelverweis** (`selbstverweis_ist_zirkel`,
  `zweierzirkel`, `kein_zirkel_ohne_verweise`).
* **Schwellensprung** (`schwellensprung_mono`, `kein_schwellensprung_bei_monotonie`): Je kleiner die verlangte Höhe, desto leichter; ist das Netto im Bemessungswert
  nicht fallend, gibt es keinen Sprung.

Die Sätze sind Sätze über die Definitionen, nicht über das Recht. Einige entfalten nur die Definition und sind so ausgewiesen (`redundanz_refl`, `leerlauf_iff`,
`mehrdeutigkeit_irrefl`, `verweis_ins_leere_gdw_nicht_bestehend`, `toter_verweis_iff`, `selbstverweis_ist_zirkel`, `redundanz_iff_basis`). Jede Art hat ein Beispiel (`Befund.beispiel_widerspruch`, `beispiel_luecke`, `beispiel_leerlauf`,
`beispiel_redundanz`, `beispiel_mehrdeutigkeit`, `beispiel_verweis_ins_leere`, `beispiel_zirkel`, `beispiel_schwellensprung`), das zeigt, dass sie nicht leer ist, und
`beispielEintrag` für die Struktur `Befund.Eintrag`.

## Nicht modelliert

* Ob ein Befund dem Gesetz zuzurechnen ist (Abstimmung bei Offenes Recht) und seine Schwere.
* Eine Prüfung, dass der Name des belegenden Satzes in `Eintrag.satz` eine Deklaration ist (er ist ein String; das Register prüft ihn nicht selbst, ein Werkzeug könnte es).
* Die Grenzbelastungsfalle von Offenes Recht mit Schritt 100 (Euro): `Schwellensprung` kennt nur den Schritt von einem Cent.
* Befunde zu Fassungen (zwei Fassungen derselben Norm, die verschieden entscheiden): Das ist `Mehrdeutigkeit` über der Zeit, wird aber hier nicht eigens ausgezeichnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Befund

/-! ## Regeln -/

/-- Eine Regel: ordnet dem Sachverhalt `s` die Rechtsfolge `f` zu (`some f`) oder trifft ihn nicht (`none`). Das ist die Grundlage der Arten
    `Widerspruch`, `Befund.Luecke`, `Leerlauf` und `Redundanz`. -/
abbrev Rechtsregel (S F : Type) : Type := S → Option F

/-! ## Widerspruch -/

/-- **Widerspruch** zweier Regeln: Es gibt einen Sachverhalt, bei dem die erste Regel die Rechtsfolge `f₁` und die zweite die Rechtsfolge `f₂` anordnet und `f₁`
    und `f₂` unvereinbar sind. Was unvereinbar heißt, ist ein Parameter (zum Beispiel „Erlaubnis gegen Verbot“ oder „erste Norm geht vor gegen zweite Norm geht vor“).
    Gemeint ist ein Satz über das Modell; er sagt nicht, dass das Gesetz widersprüchlich ist, und er ist kein Widerspruch der Logik. -/
def Widerspruch {S F : Type} (r₁ r₂ : Rechtsregel S F) (unvereinbar : F → F → Prop) : Prop :=
  ∃ (s : S) (f₁ f₂ : F), r₁ s = some f₁ ∧ r₂ s = some f₂ ∧ unvereinbar f₁ f₂

/-- **Lücke:** Es gibt einen Sachverhalt, den das Recht erfassen soll (`erfasst`, Parameter), und keine der Regeln trifft ihn. Gemeint ist die Lücke im Modell der
    Regeln; ob sie eine planwidrige Lücke im Sinn der Rechtsfortbildung ist, sagt das nicht (siehe `ABGB.Auslegung`). -/
def Luecke {S F : Type} (regeln : List (Rechtsregel S F)) (erfasst : S → Prop) : Prop :=
  ∃ s : S, erfasst s ∧ ∀ r ∈ regeln, r s = none

/-- **Leerlauf:** Die Regel ordnet bei keinem Sachverhalt etwas an. -/
def Leerlauf {S F : Type} (r : Rechtsregel S F) : Prop := ∀ s : S, r s = none

/-- **Redundanz:** Wo die Regel `r₁` eine Rechtsfolge anordnet, ordnet `r₂` dieselbe an. `r₁` ist neben `r₂` entbehrlich. Die Beziehung ist nicht symmetrisch:
    `r₂` darf mehr anordnen (`redundanz_antisymm`). -/
def Redundanz {S F : Type} (r₁ r₂ : Rechtsregel S F) : Prop := ∀ (s : S) (f : F), r₁ s = some f → r₂ s = some f

/-- **Mehrdeutigkeit:** Zwei Lesarten (Funktionen vom Fall zum Ergebnis) gehen für mindestens einen Fall verschieden aus. Ein Fall genügt; wie häufig die Lesarten abweichen, sagt
    die Art nicht. Gemeint ist: Der Wortlaut lässt beide zu, und das Modell führt beide (statt still eine zu wählen). -/
def Mehrdeutigkeit {S E : Type} (lesart₁ lesart₂ : S → E) : Prop := ∃ s : S, lesart₁ s ≠ lesart₂ s

/-- **Verweis ins Leere:** Am Stichtag `stichtag` besteht die Stelle `ziel` nicht oder gilt nicht. `besteht stichtag ziel` ist ein Parameter (Stelle existiert und gilt).
    Gemeint ist ein Verweis eines Textes auf eine Stelle; die Aussage betrifft nur diesen Stichtag. -/
def VerweisInsLeere {T Z : Type} (besteht : T → Z → Prop) (stichtag : T) (ziel : Z) : Prop := ¬ besteht stichtag ziel

/-- **Toter Verweis:** Die Stelle `ziel` besteht an keinem Stichtag. -/
def ToterVerweis {T Z : Type} (besteht : T → Z → Prop) (ziel : Z) : Prop := ∀ t : T, VerweisInsLeere besteht t ziel

/-- **Teilweise leer:** Es gibt Stichtage, an denen die Stelle `ziel` besteht, und solche, an denen sie nicht besteht (zum Beispiel wegen Übergangsrecht: für Sachverhalte
    vor einem Tag gilt die alte Fassung weiter). -/
def TeilweiseLeer {T Z : Type} (besteht : T → Z → Prop) (ziel : Z) : Prop :=
  (∃ t : T, VerweisInsLeere besteht t ziel) ∧ (∃ t : T, besteht t ziel)

/-- Verweiskette: Von `a` führt eine Folge von einem oder mehr Verweisschritten (`verweist`) nach `b`. -/
inductive Verweiskette {Z : Type} (verweist : Z → Z → Prop) : Z → Z → Prop where
  /-- Ein Verweisschritt. -/
  | direkt {a b : Z} : verweist a b → Verweiskette verweist a b
  /-- Ein Verweisschritt, dann eine Kette. -/
  | verlaengert {a b c : Z} : verweist a b → Verweiskette verweist b c → Verweiskette verweist a c

/-- **Zirkelverweis:** Eine Stelle verweist über eine Kette von Verweisen auf sich selbst. -/
def Zirkelverweis {Z : Type} (verweist : Z → Z → Prop) : Prop := ∃ z : Z, Verweiskette verweist z z

/-- **Schwellensprung:** Bei der Bemessungsgrundlage `x` Cent ist das Netto `netto x` (in Cent, ganzzahlig). Es gibt ein `x`, bei dem ein Cent mehr Bemessungsgrundlage das Netto um mindestens
    `hoehe` Cent senkt. Mit `hoehe = 1` ist das die Grenzbelastung (mehr Bemessung, weniger netto); mit `hoehe = 2` verliert man mehr, als man dazugewinnt. Was „netto“ ist
    (Bemessung abzüglich Abgabe, Einkommen nach Steuer und Abzügen …), legt das Modul fest. -/
def Schwellensprung (netto : Nat → Int) (hoehe : Nat) : Prop :=
  ∃ x : Nat, netto (x + 1) + (hoehe : Int) ≤ netto x

/-! ## Arten und Einträge -/

/-- Die Art eines Befunds (die Arten von Offenes Recht, dazu `sonstiges`). -/
inductive Befundart where
  /-- Zwei Regeln ordnen unvereinbare Rechtsfolgen an (`Widerspruch`). -/
  | widerspruch
  /-- Ein erfasster Sachverhalt fällt unter keine Regel (`Befund.Luecke`). -/
  | luecke
  /-- Eine Stelle verweist über eine Kette auf sich selbst (`Zirkelverweis`). -/
  | zirkelverweis
  /-- Ein Verweis zeigt auf eine Stelle, die nicht besteht (`VerweisInsLeere`, `ToterVerweis`). -/
  | toterVerweis
  /-- Zwei Lesarten gehen verschieden aus (`Mehrdeutigkeit`). -/
  | mehrdeutigkeit
  /-- Eine Regel ordnet nie etwas an (`Leerlauf`). -/
  | leerlauf
  /-- Eine Regel ist neben einer anderen entbehrlich (`Redundanz`). -/
  | redundanz
  /-- Rechen- oder Schwellenfehler (`Schwellensprung`). -/
  | schwellenfehler
  /-- Alles, was in keine der Arten passt. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Alle Arten. -/
def Befundart.alle : List Befundart :=
  [.widerspruch, .luecke, .zirkelverweis, .toterVerweis, .mehrdeutigkeit, .leerlauf, .redundanz, .schwellenfehler, .sonstiges]

/-- Jede Art steht in der Liste der Arten. -/
theorem Befundart.alle_vollstaendig (a : Befundart) : a ∈ Befundart.alle := by
  cases a <;> decide

/-- Ein Registereintrag. `normen`: die betroffenen Normen als Text mit Dokumentnummer (zum Beispiel „ZustG § 10 Abs 1 (NOR40192229)“); `modul`: das Modul, das den Befund
    belegt; `satz`: der Name des belegenden Satzes als Text; `offenesRecht`: die Adresse des Befunds bei Offenes Recht, wenn die Plattform denselben Befund
    unabhängig gemeldet hat, sonst `none`. -/
structure Eintrag where
  /-- Art des Befunds. -/
  art : Befundart
  /-- Kurzer Titel. -/
  titel : String
  /-- Betroffene Normen mit Dokumentnummer. -/
  normen : List String
  /-- Modul, das den Befund belegt. -/
  modul : String
  /-- Name des belegenden Satzes (als Text; der Satz steht im Modul oder im Register). -/
  satz : String
  /-- Adresse des Befunds bei Offenes Recht, falls dort unabhängig gemeldet. -/
  offenesRecht : Option String
  deriving Repr

/-- Ein Eintrag samt der Aussage, die ihn belegt, und ihrem Beweis. „Formal belegt“ heißt damit wörtlich: Ein Wert dieser Struktur ist konstruiert. -/
structure BelegterEintrag where
  /-- Der Eintrag. -/
  eintrag : Eintrag
  /-- Die belegte Aussage in der Form der Art. -/
  aussage : Prop
  /-- Der Beweis der Aussage. -/
  beleg : aussage

/-! ## Sätze über Widerspruch -/

/-- **Satz (symmetrisch):** Ist `unvereinbar` symmetrisch, ist `Widerspruch` symmetrisch. -/
theorem widerspruch_symm {S F : Type} {r₁ r₂ : Rechtsregel S F} {u : F → F → Prop}
    (hu : ∀ a b, u a b → u b a) (h : Widerspruch r₁ r₂ u) : Widerspruch r₂ r₁ u := by
  obtain ⟨s, f₁, f₂, h1, h2, h3⟩ := h
  exact ⟨s, f₂, f₁, h2, h1, hu _ _ h3⟩

/-- **Satz (Monotonie):** Wer mehr Paare als unvereinbar zählt, findet leichter einen Widerspruch. -/
theorem widerspruch_mono {S F : Type} {r₁ r₂ : Rechtsregel S F} {u u' : F → F → Prop}
    (hu : ∀ a b, u a b → u' a b) (h : Widerspruch r₁ r₂ u) : Widerspruch r₁ r₂ u' := by
  obtain ⟨s, f₁, f₂, h1, h2, h3⟩ := h
  exact ⟨s, f₁, f₂, h1, h2, hu _ _ h3⟩

/-- **Satz:** Eine Regel im Leerlauf steht mit keiner Regel im Widerspruch. -/
theorem kein_widerspruch_bei_leerlauf {S F : Type} {r₁ r₂ : Rechtsregel S F} {u : F → F → Prop}
    (hl : Leerlauf r₁) : ¬ Widerspruch r₁ r₂ u := by
  rintro ⟨s, f₁, f₂, h1, _, _⟩
  rw [hl s] at h1
  simp at h1

/-- **Satz:** Ist `r₁` neben `r₂` redundant und ist nichts mit sich selbst unvereinbar, gibt es keinen Widerspruch zwischen ihnen: Wo beide etwas anordnen, ordnen sie dasselbe an. -/
theorem redundanz_kein_widerspruch {S F : Type} {r₁ r₂ : Rechtsregel S F} {u : F → F → Prop}
    (hirr : ∀ a, ¬ u a a) (h : Redundanz r₁ r₂) : ¬ Widerspruch r₁ r₂ u := by
  rintro ⟨s, f₁, f₂, h1, h2, h3⟩
  have h4 := h s f₁ h1
  have e : f₂ = f₁ := Option.some.inj (h2.symm.trans h4)
  subst e
  exact hirr _ h3

/-! ## Sätze über Lücke, Leerlauf und Redundanz -/

/-- **Satz:** Ohne Regeln besteht eine Lücke genau dann, wenn es einen erfassten Sachverhalt gibt. -/
theorem luecke_nil_iff {S F : Type} (e : S → Prop) :
    Luecke ([] : List (Rechtsregel S F)) e ↔ ∃ s, e s := by
  constructor
  · rintro ⟨s, hs, _⟩
    exact ⟨s, hs⟩
  · rintro ⟨s, hs⟩
    exact ⟨s, hs, by simp⟩

/-- **Satz (Antitonie):** Mehr Regeln können Lücken nur schließen: Besteht eine Lücke bei der größeren Regelmenge, besteht sie bei jeder kleineren. -/
theorem luecke_antitone {S F : Type} {rs rs' : List (Rechtsregel S F)} {e : S → Prop}
    (hsub : ∀ r ∈ rs, r ∈ rs') (h : Luecke rs' e) : Luecke rs e := by
  obtain ⟨s, hs, hn⟩ := h
  exact ⟨s, hs, fun r hr => hn r (hsub r hr)⟩

/-- **Satz:** Was das Recht erfassen soll, kann man nur verkleinern, um Lücken zu verlieren: Gilt `e s` immer schon `e' s`, folgt aus einer Lücke für `e` eine für `e'`. -/
theorem luecke_mono_erfasst {S F : Type} {rs : List (Rechtsregel S F)} {e e' : S → Prop}
    (hsub : ∀ s, e s → e' s) (h : Luecke rs e) : Luecke rs e' := by
  obtain ⟨s, hs, hn⟩ := h
  exact ⟨s, hsub s hs, hn⟩

/-- **Satz:** Eine Regel im Leerlauf schließt keine Lücke: Mit ihr in der Liste besteht eine Lücke genau dann, wenn sie ohne sie besteht. -/
theorem luecke_cons_leerlauf {S F : Type} {r : Rechtsregel S F} {rs : List (Rechtsregel S F)} {e : S → Prop}
    (hl : Leerlauf r) : Luecke (r :: rs) e ↔ Luecke rs e := by
  constructor
  · rintro ⟨s, hs, hn⟩
    exact ⟨s, hs, fun r' hr' => hn r' (List.mem_cons_of_mem _ hr')⟩
  · rintro ⟨s, hs, hn⟩
    refine ⟨s, hs, fun r' hr' => ?_⟩
    rcases List.mem_cons.mp hr' with h | h
    · subst h
      exact hl s
    · exact hn r' h

/-- **Satz:** Im Leerlauf heißt: nirgends eine Rechtsfolge. (*Ausgewiesen:* entfaltet die Definition `Leerlauf` für `Option`.) -/
theorem leerlauf_iff {S F : Type} (r : Rechtsregel S F) : Leerlauf r ↔ ¬ ∃ (s : S) (f : F), r s = some f := by
  constructor
  · rintro h ⟨s, f, hf⟩
    rw [h s] at hf
    simp at hf
  · intro h s
    cases hs : r s with
    | none => rfl
    | some f => exact absurd ⟨s, f, hs⟩ h

/-- **Satz (reflexiv):** Jede Regel ist neben sich selbst redundant. (*Ausgewiesen:* entfaltet die Definition.) -/
theorem redundanz_refl {S F : Type} (r : Rechtsregel S F) : Redundanz r r := fun _ _ h => h

/-- **Satz (transitiv):** Ist `r₁` neben `r₂` und `r₂` neben `r₃` redundant, ist `r₁` neben `r₃` redundant. -/
theorem redundanz_trans {S F : Type} {r₁ r₂ r₃ : Rechtsregel S F}
    (h₁ : Redundanz r₁ r₂) (h₂ : Redundanz r₂ r₃) : Redundanz r₁ r₃ :=
  fun s f h => h₂ s f (h₁ s f h)

/-- **Satz:** Die Regel im Leerlauf ist neben jeder Regel redundant (die Bedingung ist leer erfüllt). Das ist der Grund, warum Redundanz allein wenig sagt: Eine tote Regel ist
    „redundant“, ohne etwas zu wiederholen. -/
theorem leerlauf_redundant {S F : Type} {r₁ : Rechtsregel S F} (hl : Leerlauf r₁) (r₂ : Rechtsregel S F) :
    Redundanz r₁ r₂ := by
  intro s f h
  rw [hl s] at h
  simp at h

/-- **Satz (antisymmetrisch):** Sind zwei Regeln wechselseitig redundant, sind sie gleich. -/
theorem redundanz_antisymm {S F : Type} {r₁ r₂ : Rechtsregel S F}
    (h₁ : Redundanz r₁ r₂) (h₂ : Redundanz r₂ r₁) : r₁ = r₂ := by
  funext s
  cases hs : r₁ s with
  | none =>
    cases ht : r₂ s with
    | none => rfl
    | some f =>
      have := h₂ s f ht
      rw [hs] at this
      simp at this
  | some f => exact (h₁ s f hs).symm

/-- **Satz (Form von Offenes Recht):** `Redundanz` ist gleichwertig mit der Form im Basismodul von Offenes Recht („Redundanz: Eine Regel ordnet nie etwas anderes an
    als eine andere“, `∀ s, r₁ s ≠ none → r₁ s = r₂ s`). (*Ausgewiesen:* entfaltet die Definition; der Satz belegt nur, dass beide Formen dasselbe sagen.) -/
theorem redundanz_iff_basis {S F : Type} (r₁ r₂ : Rechtsregel S F) :
    Redundanz r₁ r₂ ↔ ∀ s, r₁ s ≠ none → r₁ s = r₂ s := by
  constructor
  · intro h s hs
    cases h1 : r₁ s with
    | none => exact absurd h1 hs
    | some f => exact (h s f h1).symm
  · intro h s f hf
    have := h s (by rw [hf]; simp)
    rw [← this, hf]

/-! ## Sätze über Mehrdeutigkeit -/

/-- **Satz (irreflexiv):** Eine Lesart ist mit sich selbst nie mehrdeutig. (*Ausgewiesen:* entfaltet die Definition.) -/
theorem mehrdeutigkeit_irrefl {S E : Type} (l : S → E) : ¬ Mehrdeutigkeit l l := by
  rintro ⟨s, h⟩
  exact h rfl

/-- **Satz (symmetrisch):** Eine Mehrdeutigkeit ist symmetrisch: Es kommt nicht darauf an, welche Lesart die erste heißt. -/
theorem mehrdeutigkeit_symm {S E : Type} {a b : S → E} (h : Mehrdeutigkeit a b) : Mehrdeutigkeit b a := by
  obtain ⟨s, hs⟩ := h
  exact ⟨s, fun e => hs e.symm⟩

/-- **Satz:** Keine Mehrdeutigkeit heißt: Die Lesarten sind gleich (sie gehen bei jedem Fall gleich aus). -/
theorem nicht_mehrdeutig_iff {S E : Type} {a b : S → E} : ¬ Mehrdeutigkeit a b ↔ a = b := by
  constructor
  · intro h
    funext s
    apply Classical.byContradiction
    intro hne
    exact h ⟨s, hne⟩
  · rintro rfl
    exact mehrdeutigkeit_irrefl _

/-- **Satz (Dreieck):** Sind zwei Lesarten mehrdeutig, ist jede dritte Lesart zu mindestens einer von ihnen mehrdeutig: Es gibt keine Lesart, die zu beiden gleich ausgeht, wenn
    die beiden verschieden ausgehen. -/
theorem mehrdeutigkeit_dreieck {S E : Type} {a b c : S → E} (h : Mehrdeutigkeit a c) :
    Mehrdeutigkeit a b ∨ Mehrdeutigkeit b c := by
  obtain ⟨s, hs⟩ := h
  by_cases hab : a s = b s
  · right
    exact ⟨s, fun hbc => hs (hab.trans hbc)⟩
  · left
    exact ⟨s, hab⟩

/-- **Satz:** Gehen zwei Lesarten nach einer Weiterverarbeitung des Ergebnisses (`g`) verschieden aus, waren sie schon vorher mehrdeutig. Umgekehrt nicht: `g` kann
    Unterschiede verwischen (zum Beispiel „Datum“ zu „Wochentag“). -/
theorem mehrdeutigkeit_nach_ergebnis {S E E' : Type} (g : E → E') {a b : S → E}
    (h : Mehrdeutigkeit (fun s => g (a s)) (fun s => g (b s))) : Mehrdeutigkeit a b := by
  obtain ⟨s, hs⟩ := h
  exact ⟨s, fun e => hs (congrArg g e)⟩

/-- **Satz (Brücke zu `ABGB.Auslegung.Lesart`):** Zwei Lesarten als Mengen erfasster Fälle sind mehrdeutig (Mengen als Bool-Prädikate) genau dann, wenn sie verschieden sind. -/
theorem mehrdeutigkeit_lesart_iff {α : Type} (a b : ABGB.Auslegung.Lesart α) :
    Mehrdeutigkeit a.erfasst b.erfasst ↔ a ≠ b := by
  constructor
  · intro h hab
    subst hab
    exact mehrdeutigkeit_irrefl _ h
  · intro h
    apply Classical.byContradiction
    intro hn
    have he := nicht_mehrdeutig_iff.mp hn
    apply h
    cases a with
    | mk fa =>
      cases b with
      | mk fb =>
        have : fa = fb := he
        rw [this]

/-- **Satz:** Ist eine Lesart echt enger als eine andere (`ABGB.Auslegung.Lesart.echtEnger`), sind die beiden mehrdeutig. -/
theorem echtEnger_mehrdeutig {α : Type} {a b : ABGB.Auslegung.Lesart α} (h : a.echtEnger b) :
    Mehrdeutigkeit a.erfasst b.erfasst := by
  rw [mehrdeutigkeit_lesart_iff]
  intro hab
  subst hab
  exact h.2 (ABGB.Auslegung.enger_refl _)

/-! ## Sätze über Verweise -/

/-- **Satz (Ausgewiesen):** Ein Verweis geht an einem Stichtag ins Leere genau dann, wenn die Stelle dann nicht besteht (Entfaltung der Definition). -/
theorem verweis_ins_leere_gdw_nicht_bestehend {T Z : Type} (besteht : T → Z → Prop) (t : T) (z : Z) :
    VerweisInsLeere besteht t z ↔ ¬ besteht t z := Iff.rfl

/-- **Satz:** Ein Verweis ist tot genau dann, wenn die Stelle an keinem Stichtag besteht. (*Ausgewiesen:* entfaltet die Definition, Logik der Quantoren.) -/
theorem toter_verweis_iff {T Z : Type} (besteht : T → Z → Prop) (z : Z) :
    ToterVerweis besteht z ↔ ¬ ∃ t, besteht t z := by
  constructor
  · rintro h ⟨t, ht⟩
    exact h t ht
  · intro h t ht
    exact h ⟨t, ht⟩

/-- **Satz:** Ein teilweise leerer Verweis ist nicht tot. -/
theorem teilweise_leer_nicht_tot {T Z : Type} {besteht : T → Z → Prop} {z : Z}
    (h : TeilweiseLeer besteht z) : ¬ ToterVerweis besteht z := by
  intro ht
  obtain ⟨_, t, hb⟩ := h
  exact ht t hb

/-- **Satz:** Ein toter Verweis ist nicht teilweise leer (er ist überall leer). -/
theorem tot_nicht_teilweise_leer {T Z : Type} {besteht : T → Z → Prop} {z : Z}
    (h : ToterVerweis besteht z) : ¬ TeilweiseLeer besteht z :=
  fun ht => teilweise_leer_nicht_tot ht h

/-- **Satz (transitiv):** Verweisketten lassen sich aneinanderhängen. -/
theorem Verweiskette.trans {Z : Type} {v : Z → Z → Prop} {a b c : Z}
    (h₁ : Verweiskette v a b) (h₂ : Verweiskette v b c) : Verweiskette v a c := by
  induction h₁ with
  | direkt h => exact .verlaengert h h₂
  | verlaengert h _ ih => exact .verlaengert h (ih h₂)

/-- **Satz:** Eine Stelle, die auf sich selbst verweist, ist ein Zirkelverweis. (*Ausgewiesen:* entfaltet die Definition.) -/
theorem selbstverweis_ist_zirkel {Z : Type} {v : Z → Z → Prop} {z : Z} (h : v z z) : Zirkelverweis v :=
  ⟨z, .direkt h⟩

/-- **Satz:** Zwei Stellen, die aufeinander verweisen, sind ein Zirkelverweis. -/
theorem zweierzirkel {Z : Type} {v : Z → Z → Prop} {a b : Z} (h₁ : v a b) (h₂ : v b a) : Zirkelverweis v :=
  ⟨a, .verlaengert h₁ (.direkt h₂)⟩

/-- **Satz:** Ohne irgendeinen Verweis gibt es keinen Zirkelverweis. -/
theorem kein_zirkel_ohne_verweise {Z : Type} {v : Z → Z → Prop} (h : ∀ a b, ¬ v a b) : ¬ Zirkelverweis v := by
  rintro ⟨z, k⟩
  cases k with
  | direkt h' => exact h _ _ h'
  | verlaengert h' _ => exact h _ _ h'

/-! ## Sätze über den Schwellensprung -/

/-- **Satz (Monotonie):** Eine kleinere verlangte Höhe ist leichter zu erreichen. -/
theorem schwellensprung_mono {netto : Nat → Int} {h h' : Nat} (hh : h' ≤ h) (hs : Schwellensprung netto h) :
    Schwellensprung netto h' := by
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, by omega⟩

/-- **Satz:** Ist das Netto in der Bemessungsgrundlage nicht fallend, gibt es keinen Schwellensprung einer positiven Höhe. -/
theorem kein_schwellensprung_bei_monotonie {netto : Nat → Int} {h : Nat} (hm : ∀ x, netto x ≤ netto (x + 1))
    (hh : 0 < h) : ¬ Schwellensprung netto h := by
  rintro ⟨x, hx⟩
  have := hm x
  omega

/-! ## Beispiele (Nicht-Leerheit der Arten) -/

/-- Beispielregel: Für Sachverhalte unter fünf ordnet sie `true` an, sonst nichts. -/
def beispielRegelA : Rechtsregel Nat Bool := fun n => if n < 5 then some true else none

/-- Beispielregel: Für Sachverhalte ab drei ordnet sie `false` an, sonst nichts. -/
def beispielRegelB : Rechtsregel Nat Bool := fun n => if 3 ≤ n then some false else none

/-- Beispielregel im Leerlauf. -/
def beispielRegelLeer : Rechtsregel Nat Bool := fun _ => none

/-- Beispiel Widerspruch: `true` und `false` sind unvereinbar; bei Sachverhalt 3 gilt Regel A mit `true` und Regel B mit `false`. -/
theorem beispiel_widerspruch : Widerspruch beispielRegelA beispielRegelB (fun a b => a ≠ b) :=
  ⟨3, true, false, by decide, by decide, by decide⟩

/-- Beispiel Lücke: Der Sachverhalt 7 (erfasst sind alle unter zehn) fällt unter Regel A nicht. -/
theorem beispiel_luecke : Luecke [beispielRegelA] (fun n => n < 10) :=
  ⟨7, by decide, by decide⟩

/-- Beispiel Leerlauf: Die Regel ohne Anordnung. -/
theorem beispiel_leerlauf : Leerlauf beispielRegelLeer := fun _ => rfl

/-- Beispiel Redundanz: Wo Regel A etwas anordnet, ordnet die Regel `fun _ => some true` dasselbe an. -/
theorem beispiel_redundanz : Redundanz beispielRegelA (fun _ => some true) := by
  intro s f h
  unfold beispielRegelA at h
  split at h
  · exact h
  · simp at h

/-- Beispiel Mehrdeutigkeit: Zwei Lesarten (Verdoppeln gegen Hinzufügen von zwei) gehen beim Fall 3 verschieden aus (6 gegen 5) und beim Fall 2 gleich (4 gegen 4). -/
theorem beispiel_mehrdeutigkeit :
    Mehrdeutigkeit (fun n : Nat => 2 * n) (fun n => n + 2) ∧ (fun n : Nat => 2 * n) 2 = (fun n : Nat => n + 2) 2 :=
  ⟨⟨3, by decide⟩, by decide⟩

/-- Beispiel Verweis ins Leere: Die Stelle 3 besteht nur bis zum Stichtag 10 (Parameter). Am Stichtag 11 geht der Verweis ins Leere, am Stichtag 10 nicht: er ist teilweise leer. -/
theorem beispiel_verweis_ins_leere :
    VerweisInsLeere (fun (t : Nat) (z : Nat) => t ≤ 10 ∧ z = 3) 11 3 ∧
      ¬ VerweisInsLeere (fun (t : Nat) (z : Nat) => t ≤ 10 ∧ z = 3) 10 3 ∧
      TeilweiseLeer (fun (t : Nat) (z : Nat) => t ≤ 10 ∧ z = 3) 3 := by
  refine ⟨by simp [VerweisInsLeere], by simp [VerweisInsLeere], ⟨⟨11, by simp [VerweisInsLeere]⟩, ⟨10, by simp⟩⟩⟩

/-- Beispiel Zirkelverweis: Zwei Stellen (0 und 1) verweisen aufeinander. -/
theorem beispiel_zirkel : Zirkelverweis (fun (a b : Nat) => a + b = 1) :=
  zweierzirkel (a := 0) (b := 1) rfl rfl

/-- Beispiel Schwellensprung: Das Netto ist bei Bemessung unter 10 Cent die Bemessung, ab 10 Cent die Bemessung minus 15 Cent. Von 9 auf 10 Cent Bemessung fällt es von 9 auf −5 Cent, also um 14 Cent. -/
theorem beispiel_schwellensprung : Schwellensprung (fun x => if x < 10 then (x : Int) else (x : Int) - 15) 14 :=
  ⟨9, by decide⟩

/-- Beispiel für `Befund.Eintrag` (Nicht-Leerheit der Struktur). -/
def beispielEintrag : Eintrag :=
  { art := .mehrdeutigkeit, titel := "Beispiel", normen := ["Beispielgesetz § 1"], modul := "Beispiel.Modul",
    satz := "beispiel_mehrdeutigkeit", offenesRecht := none }

/-- Beispiel: Der Beispieleintrag ist belegt, hier durch `beispiel_mehrdeutigkeit`. -/
def beispielBelegt : BelegterEintrag :=
  { eintrag := beispielEintrag, aussage := Mehrdeutigkeit (fun n : Nat => 2 * n) (fun n => n + 2),
    beleg := beispiel_mehrdeutigkeit.1 }

end AustrianLawLean.Grundlagen.Befund
