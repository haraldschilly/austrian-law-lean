/-!
# Wertungen: ja, nein, offen (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist reine Logik und liefert die Sprache, in der die Module der
Methodenschicht (AP 174) und künftige Module unbestimmte Rechtsbegriffe führen können.

## Modellierungsregel: Wertungen als Parameter, nicht als Voreinstellung

Viele Tatbestandsmerkmale sind Wertungen (unbestimmte Rechtsbegriffe, Ermessen): „sittenwidrig“, „grob fahrlässig“, „gröblich
benachteiligend“, „angemessen“, „wichtiger Grund“. Das Modell kann sie nicht ausrechnen. Bisher stehen sie als `Bool`-Parameter, oft
mit Voreinstellung (etwa ein Feld „ausmalenGroeblich : Bool := true“ im Mietvertragscheck, ein Feld „sittenwidrig : Bool := false“ im Markenschutz). Die Regel lautet seit AP 174: **Eine Wertung
ist ein Parameter ohne Voreinstellung**, und ihr Typ kennt den Fall, dass sie nicht entschieden ist (`Wertung`, Konstruktor
`Wertung.offen`).

**Fehlerklasse „Parameter mit Voreinstellung `true`“:** Wer „:= true“ oder „:= false“ schreibt, entscheidet die Wertung im Stillen:
Ohne Angabe gilt „ja“ oder „nein“, und kein Leser sieht, dass hier gewertet wurde. Die Reviews der Ring-11-Module haben diese Klasse
mehrfach gefunden. `mitVoreinstellung` macht die versteckte Wertung sichtbar: Bei `offen` bestimmt allein die Voreinstellung das
Ergebnis (`mitVoreinstellung_offen`, `voreinstellung_entscheidet_bei_offen`).

## Was modelliert ist

* **`Wertung`:** `ja`, `nein`, `offen`. `offen` heißt: nicht entschieden, nicht „vielleicht“ und nicht „weder noch“.
* **Informationsordnung `⊑`** (`Verfeinert`): `offen` weiß weniger als `ja` und als `nein`, `ja` und `nein` sind unvergleichbar. Sie ist
  eine Halbordnung (`verfeinert_refl`, `verfeinert_trans`, `verfeinert_antisymm`, `halbordnung`).
* **Verknüpfungen nach Kleene** (`und`, `oder`, `nicht`): Ein `nein` macht ein `und` zu `nein`, ein `ja` macht ein `oder` zu `ja`,
  sonst bleibt `offen`. Jede ist monoton (`und_mono`, `oder_mono`, `nicht_mono`).
* **Ausdrücke** (`Ausdruck`, `Ausdruck.wert`): kleine Formeln über Wertungen; ihr Wert ist monoton in der Belegung (`wert_mono`).
* **Hauptsatz** (`bestimmt_bleibt`, `ausdruck_bestimmt_bleibt`): Ist ein Ergebnis mit `offen` schon `ja` oder `nein`, bleibt es bei
  jeder Entscheidung der offenen Wertungen gleich. Die Wertung muss dann nicht entschieden werden.
* **Brücke zu den alten Parametern** (`mitVoreinstellung`, `zuOption`): `Bool` mit Voreinstellung und `Option Bool` mit `none` für offen.

## Befunde

* **Offen kann entscheidend sein oder nicht** (`beispiel_nein_bestimmt`, `beispiel_offen_bleibt_offen`,
  `beispiel_offen_entscheidet`): In `und a b` mit `a = nein` ist `b` gleichgültig; mit `a = ja` hängt alles an `b`.
* **Eine Voreinstellung ist eine Wertung** (`voreinstellung_entscheidet_bei_offen`): Mit `true` und mit `false` kommen bei `offen`
  verschiedene Ergebnisse heraus; nur bei entschiedenen Wertungen ist sie ohne Wirkung (`voreinstellung_egal_bei_entschieden`).
* **Die Voreinstellung vertauscht sich nicht mit der Verneinung** (`voreinstellung_vertraegt_sich_nicht_mit_nicht`): „Nicht
  entschieden, also ja, und daher nicht nein“ ergibt etwas anderes als „nicht entschieden, also verneint offen, also ja“. Ein
  `Bool` mit Voreinstellung rechnet daher nicht dasselbe wie die Kleene-Verknüpfung.

## Nicht modelliert

* Mehr als drei Werte (etwa „wahrscheinlich“ oder Grade). Wo ein Rechtssatz Grade nennt, braucht das Modul seinen eigenen Typ.
* Die Frage, wer entscheidet (Gericht, Behörde) und wann eine offene Wertung entschieden werden muss; ebenso Beweislast und
  Beweiswürdigung. `offen` sagt nur: Das Modell entscheidet nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Wertung. `offen` heißt: nicht entschieden. -/
inductive Wertung where
  /-- Die Wertung fällt bejahend aus. -/
  | ja
  /-- Die Wertung fällt verneinend aus. -/
  | nein
  /-- Die Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

namespace Wertung

/-- Informationsordnung: `a` ist höchstens so bestimmt wie `b`, wenn `a` offen ist oder beide gleich sind. Aussprache: `b` entscheidet,
    was `a` offen lässt. -/
def Verfeinert (a b : Wertung) : Prop := a = offen ∨ a = b

@[inherit_doc] scoped infix:50 " ⊑ " => Verfeinert

instance (a b : Wertung) : Decidable (a ⊑ b) := by unfold Verfeinert; infer_instance

/-- Ausgewiesen: `offen` ist unterhalb von allem. -/
theorem offen_verfeinert (b : Wertung) : offen ⊑ b := Or.inl rfl

/-- **Satz (reflexiv):** Jede Wertung ist so bestimmt wie sie selbst. -/
theorem verfeinert_refl (a : Wertung) : a ⊑ a := Or.inr rfl

/-- **Satz (transitiv):** Entscheidet `c` was `b` offen lässt und `b` was `a` offen lässt, dann entscheidet `c`, was `a` offen lässt. -/
theorem verfeinert_trans {a b c : Wertung} (h1 : a ⊑ b) (h2 : b ⊑ c) : a ⊑ c := by
  cases a <;> cases b <;> cases c <;> simp_all [Verfeinert]

/-- **Satz (antisymmetrisch):** Zwei Wertungen, die einander verfeinern, sind gleich. -/
theorem verfeinert_antisymm {a b : Wertung} (h1 : a ⊑ b) (h2 : b ⊑ a) : a = b := by
  cases a <;> cases b <;> simp_all [Verfeinert]

/-- **Satz (Halbordnung):** Die Informationsordnung ist reflexiv, transitiv und antisymmetrisch. -/
theorem halbordnung :
    (∀ a : Wertung, a ⊑ a) ∧ (∀ a b c : Wertung, a ⊑ b → b ⊑ c → a ⊑ c) ∧ (∀ a b : Wertung, a ⊑ b → b ⊑ a → a = b) :=
  ⟨verfeinert_refl, fun _ _ _ => verfeinert_trans, fun _ _ => verfeinert_antisymm⟩

/-- Nicht-Leerheit der Ordnung: `offen ⊑ ja` und `offen ⊑ nein` gelten, `ja ⊑ nein` und `ja ⊑ offen` nicht. -/
theorem ordnung_beispiele :
    offen ⊑ ja ∧ offen ⊑ nein ∧ ¬ ja ⊑ nein ∧ ¬ ja ⊑ offen := by decide

/-- Verknüpfung „und“ nach Kleene: ein `nein` entscheidet, ein `ja` nur zusammen mit `ja`, sonst offen. -/
def und : Wertung → Wertung → Wertung
  | nein, _ => nein
  | _, nein => nein
  | ja, ja => ja
  | _, _ => offen

/-- Verknüpfung „oder“ nach Kleene: ein `ja` entscheidet, ein `nein` nur zusammen mit `nein`, sonst offen. -/
def oder : Wertung → Wertung → Wertung
  | ja, _ => ja
  | _, ja => ja
  | nein, nein => nein
  | _, _ => offen

/-- Verneinung nach Kleene: `offen` bleibt offen. -/
def nicht : Wertung → Wertung
  | ja => nein
  | nein => ja
  | offen => offen

/-- **Satz (Monotonie von „und“):** Entscheidet man die Eingaben, verfeinert sich das Ergebnis. -/
theorem und_mono {a a' b b' : Wertung} (ha : a ⊑ a') (hb : b ⊑ b') : und a b ⊑ und a' b' := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> simp_all [Verfeinert, und]

/-- **Satz (Monotonie von „oder“).** -/
theorem oder_mono {a a' b b' : Wertung} (ha : a ⊑ a') (hb : b ⊑ b') : oder a b ⊑ oder a' b' := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> simp_all [Verfeinert, oder]

/-- **Satz (Monotonie von „nicht“).** -/
theorem nicht_mono {a a' : Wertung} (ha : a ⊑ a') : nicht a ⊑ nicht a' := by
  cases a <;> cases a' <;> simp_all [Verfeinert, nicht]

/-- Ausgewiesen: Die Verneinung ist eine Involution. -/
theorem nicht_nicht (a : Wertung) : nicht (nicht a) = a := by cases a <;> rfl

/-- Auf entschiedenen Wertungen stimmen die Verknüpfungen mit `&&`, `||` und `!` überein. -/
def ofBool : Bool → Wertung
  | true => ja
  | false => nein

/-- **Satz (Verträglichkeit mit `Bool`):** Sind alle Eingaben entschieden, rechnen `und`, `oder` und `nicht` wie `&&`, `||` und `!`. -/
theorem bool_vertraeglich (a b : Bool) :
    und (ofBool a) (ofBool b) = ofBool (a && b) ∧ oder (ofBool a) (ofBool b) = ofBool (a || b) ∧
    nicht (ofBool a) = ofBool (!a) := by
  cases a <;> cases b <;> decide

/-! ## Der Hauptsatz: bestimmt bleibt bestimmt -/

/-- Eine Funktion von Belegungen (Wertungen je Nummer) auf Wertungen ist monoton, wenn Entscheiden der Eingaben das Ergebnis nur
    verfeinert. -/
def Monoton (f : (Nat → Wertung) → Wertung) : Prop :=
  ∀ b b' : Nat → Wertung, (∀ i, b i ⊑ b' i) → f b ⊑ f b'

/-- Ausgewiesen: Was verfeinert ist und nicht offen ist, ist gleich. -/
theorem gleich_wenn_bestimmt {x y : Wertung} (h : x ⊑ y) (hx : x ≠ offen) : x = y := by
  cases h with
  | inl h => exact absurd h hx
  | inr h => exact h

/-- **Hauptsatz (bestimmt bleibt bestimmt):** Ist `f` monoton und schon bei der Belegung `b` (mit offenen Wertungen) entschieden, also
    nicht `offen`, so ergibt jede Belegung `b'`, die `b` verfeinert (die offenen Wertungen entscheidet und die entschiedenen nicht
    ändert), dasselbe Ergebnis. -/
theorem bestimmt_bleibt (f : (Nat → Wertung) → Wertung) (hf : Monoton f) (b b' : Nat → Wertung)
    (hb : ∀ i, b i ⊑ b' i) (hbestimmt : f b ≠ offen) : f b' = f b :=
  (gleich_wenn_bestimmt (hf b b' hb) hbestimmt).symm

/-- Kleine Formeln über Wertungen: Variablen, Konstante und die Kleene-Verknüpfungen. -/
inductive Ausdruck where
  /-- Die Wertung mit der Nummer `i`. -/
  | var (i : Nat)
  /-- Eine feste Wertung. -/
  | const (w : Wertung)
  /-- Beide Teile. -/
  | und (a b : Ausdruck)
  /-- Einer der Teile. -/
  | oder (a b : Ausdruck)
  /-- Gegenteil. -/
  | nicht (a : Ausdruck)

/-- Wert eines Ausdrucks bei einer Belegung. -/
def Ausdruck.wert (belegung : Nat → Wertung) : Ausdruck → Wertung
  | .var i => belegung i
  | .const w => w
  | .und a b => Wertung.und (a.wert belegung) (b.wert belegung)
  | .oder a b => Wertung.oder (a.wert belegung) (b.wert belegung)
  | .nicht a => Wertung.nicht (a.wert belegung)

/-- **Satz (Monotonie der Ausdrücke):** Jeder Ausdruck ist monoton in der Belegung. -/
theorem wert_mono (e : Ausdruck) : Monoton (fun b => e.wert b) := by
  intro b b' h
  induction e with
  | var i => exact h i
  | const w => exact verfeinert_refl w
  | und a c iha ihc => exact und_mono iha ihc
  | oder a c iha ihc => exact oder_mono iha ihc
  | nicht a iha => exact nicht_mono iha

/-- **Hauptsatz für Ausdrücke:** Hat ein aus Wertungen zusammengesetzter Ausdruck bei offenen Wertungen schon den Wert `ja` oder
    `nein`, behält er ihn bei jeder Entscheidung der offenen Wertungen. -/
theorem ausdruck_bestimmt_bleibt (e : Ausdruck) (b b' : Nat → Wertung) (hb : ∀ i, b i ⊑ b' i)
    (hbestimmt : e.wert b ≠ offen) : e.wert b' = e.wert b :=
  bestimmt_bleibt (fun b => e.wert b) (wert_mono e) b b' hb hbestimmt

/-- Beispiel-Ausdruck: Wertung 0 und Wertung 1. -/
def beispielUnd : Ausdruck := .und (.var 0) (.var 1)

/-- Belegung mit zwei Wertungen. -/
def belegung2 (w0 w1 : Wertung) : Nat → Wertung
  | 0 => w0
  | 1 => w1
  | _ => offen

/-- **Beispiel (bestimmt bleibt):** Ist Wertung 0 `nein` und Wertung 1 offen, ist `beispielUnd` schon `nein`; jede Entscheidung der
    Wertung 1 (ja oder nein) lässt es dabei. Damit sind die Annahmen von `ausdruck_bestimmt_bleibt` erfüllt. -/
theorem beispiel_nein_bestimmt :
    beispielUnd.wert (belegung2 nein offen) = nein ∧
    beispielUnd.wert (belegung2 nein ja) = nein ∧ beispielUnd.wert (belegung2 nein nein) = nein := by decide

/-- Nicht-Leerheit von `ausdruck_bestimmt_bleibt`: Die Annahmen (Verfeinerung, Ergebnis nicht offen) sind für `beispielUnd` erfüllt. -/
example : beispielUnd.wert (belegung2 nein ja) = beispielUnd.wert (belegung2 nein offen) :=
  ausdruck_bestimmt_bleibt beispielUnd _ _ (by intro i; cases i with
    | zero => exact verfeinert_refl _
    | succ n => cases n <;> exact offen_verfeinert _) (by decide)

/-- **Beispiel (offen bleibt offen):** Ist Wertung 0 `ja` und Wertung 1 offen, ist `beispielUnd` offen. -/
theorem beispiel_offen_bleibt_offen : beispielUnd.wert (belegung2 ja offen) = offen := by decide

/-- **Beispiel (offen entscheidet):** Im offenen Fall hängt das Ergebnis an der offenen Wertung: Entschieden mit `ja` ergibt es `ja`, mit
    `nein` ergibt es `nein`. Hier hätte die Voreinstellung eines `Bool` das Ergebnis bestimmt. -/
theorem beispiel_offen_entscheidet :
    beispielUnd.wert (belegung2 ja ja) = ja ∧ beispielUnd.wert (belegung2 ja nein) = nein := by decide

/-! ## Brücke zu den alten Parametern -/

/-- Ein `Bool`-Parameter mit Voreinstellung `d`: `offen` wird zur Voreinstellung. Das ist das alte Verfahren. -/
def mitVoreinstellung (d : Bool) : Wertung → Bool
  | ja => true
  | nein => false
  | offen => d

/-- Ehrlicher Ergebnistyp: `none` heißt offen. -/
def zuOption : Wertung → Option Bool
  | ja => some true
  | nein => some false
  | offen => none

/-- Ausgewiesen: Bei `offen` ist das Ergebnis die Voreinstellung. -/
theorem mitVoreinstellung_offen (d : Bool) : mitVoreinstellung d offen = d := rfl

/-- **Ausgewiesen (die Voreinstellung ist eine Wertung; entfaltet `mitVoreinstellung`):** Bei `offen` bestimmt allein die Voreinstellung
    das Ergebnis: Zwei Voreinstellungen ergeben zwei verschiedene Ergebnisse. -/
theorem voreinstellung_entscheidet_bei_offen :
    mitVoreinstellung true offen = true ∧ mitVoreinstellung false offen = false := ⟨rfl, rfl⟩

/-- **Satz:** Bei entschiedenen Wertungen ist die Voreinstellung ohne Wirkung. -/
theorem voreinstellung_egal_bei_entschieden (w : Wertung) (h : w ≠ offen) (d d' : Bool) :
    mitVoreinstellung d w = mitVoreinstellung d' w := by
  cases w <;> simp_all [mitVoreinstellung]

/-- **Satz (Voreinstellung und Verneinung):** Ein `Bool` mit Voreinstellung rechnet anders als `nicht`: Mit Voreinstellung `true` wird
    `offen` zu `true`, ihr Gegenteil ist `false`; verneint man aber zuerst (`nicht offen` ist `offen`), kommt wieder `true`. -/
theorem voreinstellung_vertraegt_sich_nicht_mit_nicht :
    mitVoreinstellung true (nicht offen) ≠ !(mitVoreinstellung true offen) := by decide

/-- **Satz:** `zuOption` verliert nichts: Aus dem Ergebnis ist die Wertung wiederherstellbar, und nur `offen` ergibt `none`. -/
theorem zuOption_injektiv (a b : Wertung) (h : zuOption a = zuOption b) : a = b := by
  cases a <;> cases b <;> simp_all [zuOption]

/-- Ausgewiesen: `mitVoreinstellung` ist `zuOption` mit Voreinstellung. -/
theorem mitVoreinstellung_eq_getD (d : Bool) (w : Wertung) : mitVoreinstellung d w = (zuOption w).getD d := by
  cases w <;> rfl

/-- Nicht-Leerheit: alle drei Wertungen erreichen verschiedene Ergebnisse von `zuOption`, `offen` ergibt `none`. -/
theorem zuOption_ausgaenge : zuOption ja = some true ∧ zuOption nein = some false ∧ zuOption offen = none := ⟨rfl, rfl, rfl⟩

end Wertung

end AustrianLawLean.Grundlagen.Wertung
