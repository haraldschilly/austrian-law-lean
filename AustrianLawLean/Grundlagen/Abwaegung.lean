import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Rechtssatz

/-!
# Abwägung nach Kriterien: Präjudizien statt Rechnung

Fassung: RIS, geltende Fassung und Rechtsprechung abgefragt am 10. Dezember 2026, CC BY 4.0. Dokumentnummer: § 879 ABGB `NOR12018602`.
Rechtsprechung am 10. Dezember 2026 abgefragt: `ris.py judikatur --suchworte "bewegliches System" --gericht Justiz` (9 Treffer, alle
gelesen), `ris.py judikatur "ABGB §1324"` (Justiz, erste 20 Treffer gelesen). **Nur** Normtext, Rechtssätze und Entscheidungstexte des
RIS; keine Lehrbücher, Kommentare oder Literatur. Was ein „bewegliches System“ ist, steht hier nur so weit, wie die zitierten Rechtssätze
es sagen.

Zitat: **§ 879 Abs 1 ABGB:** „Ein Vertrag, der gegen ein gesetzliches Verbot oder gegen die guten Sitten verstößt, ist nichtig.“

## Rechtsprechung (nur Wortlaut der Rechtssätze; Zahl der Entscheidungen nach `Grundlagen.Rechtssatz`)

* **Bewegliches System, ausdrücklich:** OGH RS0016914 (180 Entscheidungen): „Durch die Bestimmung des § 879 Abs 3 ABGB wurde eine
  objektive Äquivalenzstörung und „verdünnte Willensfreiheit“ berücksichtigendes bewegliches System geschaffen.“ RS0122794 (17): „Auch im Fall von seelischen Schmerzen“ seien
  die einzelnen Bemessungskriterien „als „bewegliches System“ zu verstehen, innerhalb dessen Grenzen ein weiter Spielraum für
  die den Erfordernissen des Einzelfalls jeweils gerecht werdende Ermessensausübung besteht“; die Bemessung des Schmerzengeldes sei „global vorzunehmen“
  (der Rechtssatz betrifft seelische Schmerzen).
  Wie das System arbeitet, sagen zwei weitere der neun gelesenen Rechtssätze: RS0023237 (42, Pistensicherungspflicht): Die drei Kriterien verhielten
  sich „dergestalt“ zueinander, „dass das größere Gewicht des einen Moments das des anderen ausgleicht“. RS0107723 (12, Unterhalt der Zweitausbildung):
  Die Bestimmungsfaktoren stellten „ein bewegliches System dar“; „Je weniger“ die Berufsaussichten verbessert werden könnten, „umso geringer“ wäre
  die Verbindlichkeit des Unterhaltspflichtigen.
  RS0113490 (12): Die weiteren Sittenwidrigkeitsindikatoren werden „nach einem beweglichen System zu beurteilen“ (so das Zitat; im Rechtssatz „nach einem beweglichen System zu beurteilenden weiteren Sittenwidrigkeitsindikatoren“).
* **Abwägung der Umstände, die für und gegen Sittenwidrigkeit sprechen:** OGH RS0048309 (34): Bei der Sittenwidrigkeit von Haftungserklärungen
  volljähriger Familienangehöriger ohne zulängliches Einkommen und Vermögen sei „eine auf den Zeitpunkt des Vertragsabschlusses bezogene
  Gesamtwürdigung aller objektiven und subjektiven Umstände vorzunehmen“; zu berücksichtigen seien „bei der Abwägung der für und gegen die
  Sittenwidrigkeit sprechenden Umstände“ „etwa“ „das Abdingen bürgschaftsrechtlicher Schutzvorschriften, das Fehlen einer
  betragsmäßigen Haftungsbegrenzung“, „eine hoffnungslose Überschuldung des Hauptschuldners“, „die Verharmlosung der Tragweite oder des
  Risikos der Verpflichtung“, „die Überrumpelung des Angehörigen oder die Ausnutzung einer seelischen Zwangslage“ und „die geschäftliche
  Unerfahrenheit“. RS0048300 (62): Das grobe Missverhältnis werde erst bedeutsam, wenn der Angehörige „aus Geschäftsunerfahrenheit ohne
  wesentliches Eigeninteresse am Zustandekommen des Vertrags“ gehandelt habe. RS0113490 (12): Das krasse Missverhältnis ist
  „auslösendes Moment der Inhaltskontrolle“ und „wird daher von der Intensität der“ weiteren Indikatoren „nicht berührt“.
* **Kein Rechenschema, aber Ausgleich:** RS0122794 (17) nennt die Bemessung „global“; RS0048309 spricht von „Gesamtwürdigung“. Zahlen oder Gewichte
  der Kriterien nennt keiner der gelesenen Rechtssätze. Das Wesen eines beweglichen Systems ist nach RS0023237 und RS0107723 aber der **Ausgleich**
  (ein stärkeres Moment gleicht ein schwächeres aus; je weniger des einen, umso weniger des anderen). **Das Modell bildet das nicht ab:** Es kennt
  nur den Vergleich, bei dem ein Fall in keinem Punkt schwächer ist (`staerkerFuer`, Dominanz). Ein Fall, der in einem Punkt stärker und in einem
  anderen schwächer ist, bleibt `offen`; das heißt nicht „das Recht entscheidet nicht“, sondern „das Modell rechnet nicht aus“.
* **Grobe Fahrlässigkeit (gelesen, nicht instanziiert):** OGH RS0030331 nennt als „brauchbare Anhaltspunkte“ die Gefährlichkeit der Situation,
  den Wert der gefährdeten Interessen, das Interesse des Handelnden an seiner Vorgangsweise und die persönlichen Fähigkeiten des Handelnden,
  sagt aber nicht, in welche Richtung jedes Kriterium wirkt. Das Modell instanziiert sie nicht (siehe „Nicht modelliert“).

## Was modelliert ist

* **`Faktor`, `Fall`, `Richtung`:** Ein Faktor ist ein Kriterium mit Richtung (spricht für oder gegen das Ergebnis „ja“, etwa „sittenwidrig“).
  Ein Fall ist die Liste der Faktoren, die vorliegen. Gewichte gibt es nicht. **Annahme (Monotonie):** Jeder Faktor hat eine feste Richtung, und ein
  zusätzlicher Faktor für `e` macht den Fall nie schwächer für `e`, ein zusätzlicher dagegen nie stärker. Das steht in keinem Rechtssatz für die
  Bürgschaft; RS0107723 („je weniger … umso geringer“) sagt es für den Unterhalt. Ohne diese Annahme trägt der Schluss a fortiori nicht.
* **`staerkerFuer`:** „Fall `neu` spricht mindestens so stark für das Ergebnis `e` wie Fall `alt`“: Alle Pro-Faktoren von `alt` liegen auch
  in `neu` vor, und `neu` hat höchstens die Contra-Faktoren von `alt`. Das ist eine Präordnung (`staerkerFuer_refl`, `staerkerFuer_trans`,
  `praeordnung`). Sie ist nicht total (`nicht_total`) und vertauscht sich mit dem Gegenergebnis (`staerkerFuer_dual`).
* **`Praejudiz`, `Praejudiz.deckt`:** Ein entschiedener Fall mit Ergebnis. Er deckt einen neuen Fall für das Ergebnis `e`, wenn er für `e`
  entschieden ist und der neue Fall mindestens so stark für `e` spricht.
* **`abwaegung`:** Ergebnis als `Wertung`: `ja` oder `nein` nur, wenn Präjudizien nur eine Richtung decken, sonst `offen`.
  Die Abwägung wird nie ausgerechnet (`ohne_praejudiz_offen`).
* **Konsistenz** (`Praejudiz.Widerspruch`): zwei Präjudizien widersprechen sich genau dann, wenn eines decken würde, was das andere anders
  entschieden hat (`widerspruch_iff`).
* **Anwendung** (`Sittenwidrigkeit`): Kriterienkatalog der Sittenwidrigkeit von Familienbürgschaften nach RS0048309, RS0048300 und
  RS0113490, mit erfundenen Fällen.

## Befunde

* **A fortiori, nie umgekehrt** (`a_fortiori`, `nie_umgekehrt`; Annahme: Monotonie der Faktoren, siehe oben; der Satz entfaltet `abwaegung` und ist kein
  Befund über das Recht): Ist ein Fall mit Ergebnis `e` entschieden und spricht der neue Fall mindestens
  so stark für `e`, ist `e` für ihn gedeckt (vorausgesetzt, kein Präjudiz deckt das Gegenteil). Ein `ja` oder `nein` der Abwägung hat immer
  ein deckendes Präjudiz; sonst bleibt der Fall `offen`.
* **Ein neues Präjudiz dreht nichts um** (`neues_praejudiz_dreht_nicht_um`): Ein von Präjudizien gedecktes `ja` oder `nein` wird durch ein
  weiteres Präjudiz höchstens `offen`, nie das Gegenteil.
* **Widersprüchliche Präjudizien** (`widerspruch_iff`, `beispiel_widerspruch`): Zwei Präjudizien mit entgegengesetztem Ergebnis decken
  einen neuen Fall in beide Richtungen genau dann, wenn das Nein-Präjudiz mindestens so stark für „ja“ spricht wie das Ja-Präjudiz.
  Dann entscheidet `abwaegung` nicht, sie bleibt `offen` (`widerspruch_gibt_offen`).
* **Offen ist der Normalfall** (`beispiel_offen`): Ein Fall, der in einem Punkt stärker, in einem anderen schwächer ist als jedes Präjudiz,
  wird nicht entschieden. Das Modell sagt dann nicht „wahrscheinlich ja“.
* **Jedes Kriterium hat einen gefestigten Beleg** (`jedes_kriterium_belegt`; Schwelle als Parameter).

## Nicht modelliert

* Gewichte, Schwellen und die Frage, wie viele Pro-Faktoren einen Contra-Faktor aufwiegen. Kein gelesener Rechtssatz nennt sie. Die
  Abwägung selbst bleibt Sache des Gerichts.
* Die Richtung der Kriterien. **Kein gelesener Rechtssatz sagt, ob ein Umstand „für“ oder „gegen“ die Sittenwidrigkeit spricht;** RS0048309 nennt sie
  nur als zu berücksichtigende Umstände „etwa“. Dass die sieben Umstände aus RS0048309 für die Sittenwidrigkeit sprechen, ist der naheliegende Sinn
  (Lesart); beim Eigeninteresse folgt die Richtung dem Wortlaut von RS0048300 („ohne wesentliches Eigeninteresse“ als Voraussetzung der Bedeutung
  des Missverhältnisses): **Lesart des Wortlauts**. Dort sind zudem Geschäftsunerfahrenheit **und** fehlendes Eigeninteresse nicht bloß Umstände,
  sondern Voraussetzung dafür, dass das Missverhältnis „erst“ bedeutsam wird; das Modell führt beide als Faktoren (`Sittenwidrigkeit.Kriterium`).
* Die Kriterien der groben Fahrlässigkeit (RS0030331 und weitere): Sie nennen Anhaltspunkte ohne Richtung; eine Instanziierung wäre erfunden.
* Der absolute Betrag der Haftung und weitere Umstände („unter anderem“), Teilnichtigkeit (RS0113490 Pkt 2), Beweislast (RS0048300).
* Entscheidungstexte als Präjudizien: Die Fälle unten sind **erfunden** und stützen sich auf keine bestimmte Entscheidung.
* Die Frage, ob und wie weit ein früherer Fall bindet; das Modell zählt ihn nur als Stütze (Parameter: die Liste der Präjudizien).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Abwaegung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)

/-- Richtung eines Faktors bezogen auf das Ergebnis „ja“ (etwa: das Geschäft ist sittenwidrig). -/
inductive Richtung where
  /-- Der Faktor spricht für „ja“. -/
  | pro
  /-- Der Faktor spricht gegen „ja“. -/
  | contra
  deriving DecidableEq, Repr

/-- Das Gegenteil einer Richtung. -/
def Richtung.gegenteil : Richtung → Richtung
  | .pro => .contra
  | .contra => .pro

/-- Die Richtung, die für das Ergebnis `e` spricht: bei „ja“ (`true`) pro, bei „nein“ (`false`) contra. -/
def Richtung.fuer (e : Bool) : Richtung := if e then .pro else .contra

/-- Ein Faktor: ein Kriterium `K` mit Richtung. -/
structure Faktor (K : Type) where
  /-- Das Kriterium. -/
  kriterium : K
  /-- Seine Richtung bezogen auf „ja“. -/
  richtung : Richtung
  deriving DecidableEq, Repr

/-- Ein Fall ist die Liste der Faktoren, die vorliegen. Gewichte gibt es nicht. -/
abbrev Fall (K : Type) := List (Faktor K)

section
variable {K : Type}

/-- „Der Fall `neu` spricht mindestens so stark für das Ergebnis `e` wie der Fall `alt`“: Alle Faktoren von `alt`, die für `e` sprechen,
    liegen in `neu` vor, und alle Faktoren von `neu`, die gegen `e` sprechen, liegen schon in `alt` vor. -/
def staerkerFuer (e : Bool) (neu alt : Fall K) : Prop :=
  (∀ x ∈ alt, x.richtung = Richtung.fuer e → x ∈ neu) ∧ (∀ x ∈ neu, x.richtung = (Richtung.fuer e).gegenteil → x ∈ alt)

instance [DecidableEq K] (e : Bool) (neu alt : Fall K) : Decidable (staerkerFuer e neu alt) := by
  unfold staerkerFuer; infer_instance

/-- **Satz (reflexiv):** Jeder Fall spricht mindestens so stark für `e` wie er selbst. -/
theorem staerkerFuer_refl (e : Bool) (f : Fall K) : staerkerFuer e f f :=
  ⟨fun _ hx _ => hx, fun _ hx _ => hx⟩

/-- **Satz (transitiv):** Spricht `c` mindestens so stark für `e` wie `b` und `b` wie `a`, dann `c` wie `a`. -/
theorem staerkerFuer_trans (e : Bool) {a b c : Fall K} (h1 : staerkerFuer e c b) (h2 : staerkerFuer e b a) :
    staerkerFuer e c a :=
  ⟨fun x hx hr => h1.1 x (h2.1 x hx hr) hr, fun x hx hr => h2.2 x (h1.2 x hx hr) hr⟩

/-- **Satz (Präordnung):** `staerkerFuer` ist reflexiv und transitiv. -/
theorem praeordnung (e : Bool) :
    (∀ f : Fall K, staerkerFuer e f f) ∧ (∀ a b c : Fall K, staerkerFuer e c b → staerkerFuer e b a → staerkerFuer e c a) :=
  ⟨staerkerFuer_refl e, fun _ _ _ => staerkerFuer_trans e⟩

/-- **Satz (Dualität; ausgewiesen: Symmetrie der Definition `staerkerFuer`):** `neu` spricht mindestens so stark für „ja“ wie `alt` genau dann, wenn `alt` mindestens so stark für „nein“
    spricht wie `neu`. -/
theorem staerkerFuer_dual (neu alt : Fall K) (e : Bool) : staerkerFuer (!e) alt neu ↔ staerkerFuer e neu alt := by
  cases e <;> exact ⟨fun ⟨a, b⟩ => ⟨b, a⟩, fun ⟨a, b⟩ => ⟨b, a⟩⟩

end

/-- Ein entschiedener Fall: die Faktoren, wie festgestellt, und das Ergebnis (`true` für „ja“). -/
structure Praejudiz (K : Type) where
  /-- Die Faktoren des entschiedenen Falls. -/
  fall : Fall K
  /-- Das Ergebnis: `true` für „ja“, `false` für „nein“. -/
  ergebnis : Bool

section
variable {K : Type}

/-- Das Präjudiz `p` deckt den neuen Fall für das Ergebnis `e`: Es ist für `e` entschieden, und der neue Fall spricht mindestens so
    stark für `e`. -/
def Praejudiz.deckt (p : Praejudiz K) (neu : Fall K) (e : Bool) : Prop := p.ergebnis = e ∧ staerkerFuer e neu p.fall

instance [DecidableEq K] (p : Praejudiz K) (neu : Fall K) (e : Bool) : Decidable (p.deckt neu e) := by
  unfold Praejudiz.deckt; infer_instance

variable [DecidableEq K]

/-- Das Ergebnis der Abwägung für `neu` bei Präjudizien `ps`: `ja`, wenn ein Präjudiz „ja“ deckt und keines „nein“; `nein`
    umgekehrt; sonst `offen` (kein Präjudiz deckt den Fall, oder die Präjudizien decken beide Richtungen). Ausgerechnet wird nichts. -/
def abwaegung (ps : List (Praejudiz K)) (neu : Fall K) : Wertung :=
  match ps.any (fun p => decide (p.deckt neu true)), ps.any (fun p => decide (p.deckt neu false)) with
  | true, false => .ja
  | false, true => .nein
  | _, _ => .offen

theorem any_deckt (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool) :
    ps.any (fun p => decide (p.deckt neu e)) = true ↔ ∃ p ∈ ps, p.deckt neu e := by
  simp [List.any_eq_true]

/-- **Satz (nie umgekehrt; ausgewiesen: entfaltet `abwaegung`):** Entscheidet die Abwägung mit `ja` oder `nein`, so deckt ein Präjudiz mit genau diesem Ergebnis den Fall, und
    keines deckt das Gegenteil. Ohne deckendes Präjudiz ist die Abwägung `offen`. -/
theorem nie_umgekehrt (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool) (h : abwaegung ps neu = ofBool e) :
    (∃ p ∈ ps, p.deckt neu e) ∧ ¬ ∃ p ∈ ps, p.deckt neu (!e) := by
  unfold abwaegung at h
  have h1 := any_deckt ps neu true
  have h2 := any_deckt ps neu false
  cases e <;> revert h <;> cases hT : ps.any (fun p => decide (p.deckt neu true)) <;>
    cases hF : ps.any (fun p => decide (p.deckt neu false)) <;> simp [ofBool] <;> simp_all

/-- **Hauptsatz (a fortiori):** Ist ein Präjudiz mit Ergebnis `e` entschieden und spricht der neue Fall mindestens so stark für `e`, dann
    ist `e` für ihn gedeckt: Die Abwägung ergibt `e`, sofern kein Präjudiz das Gegenteil deckt. Deckt eines das Gegenteil, ist der Fall
    `offen` (`widerspruch_gibt_offen`); entschieden wird nie umgekehrt. -/
theorem a_fortiori (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool) (p : Praejudiz K) (hp : p ∈ ps)
    (hdeckt : p.deckt neu e) (hkein : ¬ ∃ q ∈ ps, q.deckt neu (!e)) : abwaegung ps neu = ofBool e := by
  have h1 := any_deckt ps neu true
  have h2 := any_deckt ps neu false
  unfold abwaegung
  cases e
  · have a : ps.any (fun p => decide (p.deckt neu false)) = true := h2.2 ⟨p, hp, hdeckt⟩
    have b : ps.any (fun p => decide (p.deckt neu true)) = false := by
      cases hT : ps.any (fun p => decide (p.deckt neu true)) with
      | false => rfl
      | true => exact absurd (h1.1 hT) hkein
    simp [a, b, ofBool]
  · have a : ps.any (fun p => decide (p.deckt neu true)) = true := h1.2 ⟨p, hp, hdeckt⟩
    have b : ps.any (fun p => decide (p.deckt neu false)) = false := by
      cases hF : ps.any (fun p => decide (p.deckt neu false)) with
      | false => rfl
      | true => exact absurd (h2.1 hF) hkein
    simp [a, b, ofBool]

/-- **Satz (ohne Präjudiz offen; ausgewiesen: entfaltet `abwaegung`):** Deckt kein Präjudiz den Fall, ist die Abwägung `offen`. Insbesondere ohne Präjudizien. -/
theorem ohne_praejudiz_offen (ps : List (Praejudiz K)) (neu : Fall K) (h : ¬ ∃ p ∈ ps, p.deckt neu true ∨ p.deckt neu false) :
    abwaegung ps neu = .offen := by
  have h1 := any_deckt ps neu true
  have h2 := any_deckt ps neu false
  have a : ps.any (fun p => decide (p.deckt neu true)) = false := by
    cases hT : ps.any (fun p => decide (p.deckt neu true)) with
    | false => rfl
    | true => obtain ⟨p, hp, hd⟩ := h1.1 hT; exact absurd ⟨p, hp, Or.inl hd⟩ h
  have b : ps.any (fun p => decide (p.deckt neu false)) = false := by
    cases hF : ps.any (fun p => decide (p.deckt neu false)) with
    | false => rfl
    | true => obtain ⟨p, hp, hd⟩ := h2.1 hF; exact absurd ⟨p, hp, Or.inr hd⟩ h
  simp [abwaegung, a, b]

/-- Ausgewiesen: Ohne Präjudizien ist jeder Fall offen. -/
theorem abwaegung_nil (neu : Fall K) : abwaegung [] neu = .offen := rfl

/-- **Satz (ein neues Präjudiz dreht nichts um):** Ist ein Fall mit `e` gedeckt (`ja` oder `nein`), so wird er durch ein weiteres Präjudiz
    nie zum Gegenteil (höchstens zu `offen`, wenn das neue Präjudiz das Gegenteil deckt). -/
theorem neues_praejudiz_dreht_nicht_um (ps : List (Praejudiz K)) (neu : Fall K) (p : Praejudiz K) (e : Bool)
    (h : abwaegung ps neu = ofBool e) : abwaegung (p :: ps) neu ≠ ofBool (!e) := by
  have he := (nie_umgekehrt ps neu e h).1
  intro h'
  have := (nie_umgekehrt (p :: ps) neu (!e) h').2
  obtain ⟨q, hq, hd⟩ := he
  exact this ⟨q, List.mem_cons_of_mem _ hq, by simpa using hd⟩

/-- Zwei Präjudizien widersprechen sich, wenn das erste „ja“ und das zweite „nein“ entschieden hat und das zweite mindestens so stark für
    „ja“ spricht wie das erste. -/
def Praejudiz.Widerspruch (p1 p2 : Praejudiz K) : Prop :=
  p1.ergebnis = true ∧ p2.ergebnis = false ∧ staerkerFuer true p2.fall p1.fall

omit [DecidableEq K] in
/-- **Satz (Konsistenz):** Zwei Präjudizien mit entgegengesetztem Ergebnis (`p1` für „ja“, `p2` für „nein“) decken einen neuen Fall in
    beide Richtungen genau dann, wenn sie sich widersprechen, das heißt `p2` mindestens so stark für „ja“ spricht wie `p1`. -/
theorem widerspruch_iff (p1 p2 : Praejudiz K) (h1 : p1.ergebnis = true) (h2 : p2.ergebnis = false) :
    (∃ neu : Fall K, p1.deckt neu true ∧ p2.deckt neu false) ↔ p1.Widerspruch p2 := by
  constructor
  · rintro ⟨neu, ⟨_, a⟩, ⟨_, b⟩⟩
    exact ⟨h1, h2, staerkerFuer_trans true ((staerkerFuer_dual neu p2.fall false).2 b) a⟩
  · rintro ⟨_, _, h⟩
    exact ⟨p2.fall, ⟨h1, h⟩, ⟨h2, staerkerFuer_refl false p2.fall⟩⟩

/-- **Satz (ausgewiesen: entfaltet `abwaegung`):** Decken zwei Präjudizien einen Fall in beide Richtungen, entscheidet die Abwägung nicht: `offen`. -/
theorem widerspruch_gibt_offen (ps : List (Praejudiz K)) (neu : Fall K) (p q : Praejudiz K) (hp : p ∈ ps) (hq : q ∈ ps)
    (hd1 : p.deckt neu true) (hd2 : q.deckt neu false) : abwaegung ps neu = .offen := by
  have a : ps.any (fun p => decide (p.deckt neu true)) = true := (any_deckt ps neu true).2 ⟨p, hp, hd1⟩
  have b : ps.any (fun p => decide (p.deckt neu false)) = true := (any_deckt ps neu false).2 ⟨q, hq, hd2⟩
  simp [abwaegung, a, b]

end

/-! ## Anwendung: Sittenwidrigkeit einer Familienbürgschaft (erfundene Fälle) -/

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0048309 (OGH, § 879 ABGB): Gesamtwürdigung, Abwägung der für und gegen die Sittenwidrigkeit sprechenden Umstände. 34
    Entscheidungen (Zählweise: Dateikopf von `Grundlagen.Rechtssatz`). -/
def rs0048309 : Rechtssatz :=
  { nummer := "RS0048309", gericht := .ogh, normen := ["ABGB §879 BIIi", "KSchG §25c"], entscheidungen := 34,
    leitsatz := "Zu berücksichtigen sind bei der Abwägung der für und gegen die Sittenwidrigkeit sprechenden Umstände" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0048300 (OGH): Missverhältnis bedeutsam, wenn der Angehörige aus Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse
    gehandelt hat. 62 Entscheidungen. -/
def rs0048300 : Rechtssatz :=
  { nummer := "RS0048300", gericht := .ogh, normen := ["ABGB §879 BIIi", "ZPO §502 Abs1 A", "KSchG §25c"], entscheidungen := 62,
    leitsatz := "aus Geschäftsunerfahrenheit ohne wesentliches Eigeninteresse am Zustandekommen des Vertrags" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0113490 (OGH): krasses Missverhältnis als auslösendes Moment; weitere Indikatoren nach einem beweglichen System. 12
    Entscheidungen. -/
def rs0113490 : Rechtssatz :=
  { nummer := "RS0113490", gericht := .ogh, normen := ["ABGB §879 BIIi", "ABGB §1346 D", "ABGB §1346 G"], entscheidungen := 12,
    leitsatz := "nach einem beweglichen System zu beurteilenden weiteren Sittenwidrigkeitsindikatoren" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0016914 (OGH): § 879 Abs 3 ABGB als bewegliches System. 180 Entscheidungen. -/
def rs0016914 : Rechtssatz :=
  { nummer := "RS0016914", gericht := .ogh, normen := ["ABGB §879 Abs3 E", "ABGB §879a"], entscheidungen := 180,
    leitsatz := "bewegliches System geschaffen" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0122794 (OGH): Bemessungskriterien (bei seelischen Schmerzen) als bewegliches System, das Schmerzengeld global zu bemessen. 17 Entscheidungen. -/
def rs0122794 : Rechtssatz :=
  { nummer := "RS0122794", gericht := .ogh, normen := ["ABGB §1325"], entscheidungen := 17,
    leitsatz := "die einzelnen Bemessungskriterien als „bewegliches System\" zu verstehen" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0023237 (OGH, Pistensicherungspflicht): bewegliches System; das größere Gewicht des einen Moments gleicht das des anderen aus.
    42 Entscheidungen. Nicht instanziiert (siehe „Nicht modelliert“). -/
def rs0023237 : Rechtssatz :=
  { nummer := "RS0023237", gericht := .ogh, normen := ["ABGB §1295 IId4b1"], entscheidungen := 42,
    leitsatz := "dass das größere Gewicht des einen Moments das des anderen ausgleicht" }

open Grundlagen.Rechtssatz in
/-- Rechtssatz RS0107723 (OGH, Unterhalt bei Zweitausbildung): bewegliches System; „Je weniger“ Berufsaussichten verbessert werden, „umso geringer“ die
    Verbindlichkeit. 12 Entscheidungen. Nicht instanziiert. -/
def rs0107723 : Rechtssatz :=
  { nummer := "RS0107723", gericht := .ogh, normen := ["ABGB §140 Cb"], entscheidungen := 12,
    leitsatz := "ein bewegliches System dar, das eine den jeweiligen Umständen des Einzelfalls angepasste Ausmittlung der weiterbestehenden Unterhaltspflicht ermöglichen soll" }

namespace Sittenwidrigkeit

/-- Kriterien der Sittenwidrigkeit einer Haftungserklärung eines volljährigen Angehörigen, so wie RS0048309 und RS0048300 sie nennen.
    Das krasse Missverhältnis ist kein Kriterium der Abwägung, sondern der Auslöser (`pruefung`). -/
inductive Kriterium where
  /-- Abdingen bürgschaftsrechtlicher Schutzvorschriften (RS0048309). -/
  | schutzvorschriftenAbbedungen
  /-- Fehlen einer betragsmäßigen Haftungsbegrenzung (RS0048309). -/
  | keineHaftungsgrenze
  /-- Hoffnungslose Überschuldung des Hauptschuldners (RS0048309). -/
  | hoffnungsloseUeberschuldung
  /-- Verharmlosung der Tragweite oder des Risikos durch einen Angestellten der Bank (RS0048309). -/
  | verharmlosung
  /-- Überrumpelung des Angehörigen (RS0048309). -/
  | ueberrumpelung
  /-- Ausnutzung einer seelischen Zwangslage (RS0048309). -/
  | zwangslage
  /-- Geschäftliche Unerfahrenheit (RS0048309, RS0048300). -/
  | geschaeftsunerfahrenheit
  /-- Wesentliches Eigeninteresse am Zustandekommen des Vertrags (RS0048300: Lesart des Wortlauts, spricht gegen Sittenwidrigkeit; dort Voraussetzung
      dafür, dass das Missverhältnis bedeutsam wird). -/
  | eigeninteresse
  deriving DecidableEq, Repr

open Kriterium in
/-- Die Richtung des Kriteriums bezogen auf „sittenwidrig“: sieben sprechen dafür, das Eigeninteresse dagegen. **Beides ist Lesart:** Kein
    Rechtssatz sagt „für“ oder „gegen“; das Eigeninteresse folgt dem Wortlaut von RS0048300, die sieben dem naheliegenden Sinn von RS0048309. -/
def Kriterium.richtung : Kriterium → Richtung
  | eigeninteresse => .contra
  | _ => .pro

/-- Ein Faktor mit der Richtung, die der Katalog dem Kriterium gibt. -/
def faktor (k : Kriterium) : Faktor Kriterium := ⟨k, k.richtung⟩

open Grundlagen.Rechtssatz in
/-- Der Rechtssatz, der das Kriterium nennt. -/
def Kriterium.beleg : Kriterium → Rechtssatz
  | .eigeninteresse => rs0048300
  | _ => rs0048309

/-- **Satz (Beleg):** Mit der Schwelle 10 (Parameter, siehe `Grundlagen.Rechtssatz`) ist jedes Kriterium durch einen gefestigten Rechtssatz
    belegt. Belegt ist nur, dass der Rechtssatz das Kriterium nennt, nicht seine Richtung (siehe `Kriterium.richtung`). -/
theorem jedes_kriterium_belegt (k : Kriterium) : Grundlagen.Rechtssatz.gefestigt 10 k.beleg = true := by
  cases k <;> decide

/-- Prüfung der Sittenwidrigkeit: Ohne krasses Missverhältnis (Auslöser nach RS0113490) sagt kein gelesener Rechtssatz etwas; das Modell
    lässt die Wertung `offen`. Mit Auslöser entscheidet die Abwägung nach Präjudizien. -/
def pruefung (ausloeser : Bool) (ps : List (Praejudiz Kriterium)) (neu : Fall Kriterium) : Wertung :=
  if ausloeser then abwaegung ps neu else .offen

/-- **Erfundenes** Präjudiz A (kein Entscheidungstext): ohne Haftungsgrenze, durch einen Bankangestellten verharmlost, Angehöriger
    geschäftsunerfahren; entschieden: sittenwidrig. -/
def praejudizA : Praejudiz Kriterium :=
  ⟨[faktor .keineHaftungsgrenze, faktor .verharmlosung, faktor .geschaeftsunerfahrenheit], true⟩

/-- **Erfundenes** Präjudiz B: nur Schutzvorschriften abbedungen, aber wesentliches Eigeninteresse; entschieden: nicht sittenwidrig. -/
def praejudizB : Praejudiz Kriterium :=
  ⟨[faktor .schutzvorschriftenAbbedungen, faktor .eigeninteresse], false⟩

/-- Die Präjudizien A und B. -/
def praejudizien : List (Praejudiz Kriterium) := [praejudizA, praejudizB]

/-- **Erfundener** neuer Fall N1: alles wie bei A und zusätzlich Überrumpelung. -/
def fallN1 : Fall Kriterium :=
  [faktor .keineHaftungsgrenze, faktor .verharmlosung, faktor .geschaeftsunerfahrenheit, faktor .ueberrumpelung]

/-- **Erfundener** neuer Fall N2: nur das Eigeninteresse, sonst nichts (weniger als bei B). -/
def fallN2 : Fall Kriterium := [faktor .eigeninteresse]

/-- **Erfundener** neuer Fall N3: Überrumpelung und Eigeninteresse; stärker als B in einem Punkt, schwächer als A in anderen. -/
def fallN3 : Fall Kriterium := [faktor .ueberrumpelung, faktor .eigeninteresse]

/-- **Beispiel (ja, gedeckt):** N1 ist von A für „ja“ gedeckt (und B deckt es nicht). Das erfüllt alle Annahmen von `a_fortiori`. -/
theorem beispiel_ja : abwaegung praejudizien fallN1 = .ja := by decide

/-- **Beispiel (nein, gedeckt):** N2 ist von B für „nein“ gedeckt. -/
theorem beispiel_nein : abwaegung praejudizien fallN2 = .nein := by decide

/-- **Beispiel (offen):** N3 ist weder von A noch von B gedeckt: Das Modell entscheidet nicht. -/
theorem beispiel_offen : abwaegung praejudizien fallN3 = .offen := by decide

/-- Nicht-Leerheit von `a_fortiori`: A deckt N1 für „ja“, kein Präjudiz deckt N1 für „nein“. -/
example : abwaegung praejudizien fallN1 = ofBool true :=
  a_fortiori praejudizien fallN1 true praejudizA (by simp [praejudizien]) (by decide) (by decide)

/-- Nicht-Leerheit von `neues_praejudiz_dreht_nicht_um`: Zu `beispiel_ja` ein weiteres Präjudiz (B). -/
example : abwaegung (praejudizB :: praejudizien) fallN1 ≠ .nein :=
  neues_praejudiz_dreht_nicht_um praejudizien fallN1 praejudizB true beispiel_ja

/-- Nicht-Leerheit von `neues_praejudiz_dreht_nicht_um` für `nein`: Zu `beispiel_nein` ein weiteres Präjudiz (A). -/
example : abwaegung (praejudizA :: praejudizien) fallN2 ≠ .ja :=
  neues_praejudiz_dreht_nicht_um praejudizien fallN2 praejudizA false beispiel_nein

/-- **Beispiel (ohne Präjudizien offen):** Ohne Präjudiz bleibt auch N1 offen. -/
theorem beispiel_ohne_praejudiz : abwaegung [] fallN1 = .offen := rfl

/-- **Beispiel (Auslöser):** Ohne krasses Missverhältnis bleibt N1 offen, mit Missverhältnis ist es `ja`. -/
theorem beispiel_ausloeser :
    pruefung false praejudizien fallN1 = .offen ∧ pruefung true praejudizien fallN1 = .ja := by decide

/-- **Erfundenes** Präjudiz C: entschieden „nein“, obwohl es dieselben Faktoren hat wie A und noch einen mehr. Es widerspricht A. -/
def praejudizC : Praejudiz Kriterium :=
  ⟨[faktor .keineHaftungsgrenze, faktor .verharmlosung, faktor .geschaeftsunerfahrenheit, faktor .zwangslage], false⟩

/-- **Beispiel (Widerspruch):** A (ja) und C (nein) widersprechen sich, und beide decken den Fall, den C entschieden hat: A für „ja“, C für „nein“;
    die Abwägung ist `offen` (`widerspruch_gibt_offen`). -/
theorem beispiel_widerspruch :
    praejudizA.Widerspruch praejudizC ∧ abwaegung [praejudizA, praejudizC] praejudizC.fall = .offen := by
  refine ⟨⟨rfl, rfl, by decide⟩, ?_⟩
  exact widerspruch_gibt_offen _ _ praejudizA praejudizC (by simp) (by simp) (by decide) (by decide)

/-- Nicht-Leerheit von `widerspruch_iff`: Für A und C gibt es einen Fall, den beide decken. -/
example : ∃ neu : Fall Kriterium, praejudizA.deckt neu true ∧ praejudizC.deckt neu false :=
  (widerspruch_iff praejudizA praejudizC rfl rfl).2 beispiel_widerspruch.1

/-- **Satz (nicht total):** Die Ordnung `staerkerFuer` ist nicht total: Von N3 und A spricht keiner mindestens so stark für „ja“ wie der
    andere. -/
theorem nicht_total :
    ¬ staerkerFuer true fallN3 praejudizA.fall ∧ ¬ staerkerFuer true praejudizA.fall fallN3 := by decide

end Sittenwidrigkeit

end AustrianLawLean.Grundlagen.Abwaegung
