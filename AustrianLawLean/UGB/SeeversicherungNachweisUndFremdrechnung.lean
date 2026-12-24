/-!
# UGB §§ 882, 883, 884, 885, 886, 887, 888, 889

RIS, Gesetzesnummer 10001702, CC BY 4.0. Mit KI erstellte GraphOS-Modelle.
Die Beweise betreffen die jeweils angegebenen Modellannahmen.
-/
namespace AustrianLawLean.UGB.SeeversicherungNachweisUndFremdrechnung

/- § 882 · https://offenesrecht.at/#/code/einheit/20704 -/
namespace P882

/-- @key p882/abs1 „Schadensberechnung dem Versicherer mitzuteilen“
@key p882/abs2 „zugleich durch genügende Belege“
@key p882/abs2/z1 „sein Interesse“
@key p882/abs2/z2 „den Gefahren der See ausgesetzt“
@key p882/abs2/z3 „den Unfall“
@key p882/abs2/z4 „den Schaden und dessen Umfang“
Grundregel ohne Befreiungen. Belege sind jeweils auf Gleichzeitigkeit und Genügen geprüft. -/
def grundnachweis (berechnung interesse seegefahr unfall schaden umfang : Bool) : Bool :=
  berechnung && interesse && seegefahr && unfall && schaden && umfang

theorem umfangNoetig (b i g u s : Bool) :
    grundnachweis b i g u s false = false := by simp [grundnachweis]
theorem berechnungNoetig (i g u s m : Bool) :
    grundnachweis false i g u s m = false := by simp [grundnachweis]
example : grundnachweis true true true true true true = true := rfl
example : grundnachweis true true false true true true = false := rfl
example : grundnachweis true true true false true true = false := rfl

end P882

/- § 883 · https://offenesrecht.at/#/code/einheit/20705 -/
namespace P883

/-- @key p883 „Bei der Versicherung für fremde Rechnung“ Nachweis des Auftrags, bei Abschluss „ohne Auftrag“ Umstände für das Interesse des Versicherten.
Nur die Zusatzanforderung wird geprüft. Ob ein Auftrag vorlag, ist von dessen Beweis getrennt. -/
def zusatzErfuellt (fremd auftrag auftragBelegt interesseDargetan : Bool) : Bool :=
  if fremd then (if auftrag then auftragBelegt else interesseDargetan) else true

theorem ohneAuftrag (b i : Bool) : zusatzErfuellt true false b i = i := rfl
theorem keinErsatz (i : Bool) : zusatzErfuellt true true false i = false := rfl
example : zusatzErfuellt false false false false = true := rfl
example : zusatzErfuellt true true true false = true := rfl
example : zusatzErfuellt true false false false = false := rfl

end P883

/- § 884 · https://offenesrecht.at/#/code/einheit/20710 -/
namespace P884

inductive Beleg where
  | besichtigung | abschaetzung | kostenanschlag | sonstiger

/-- @key p884/t0/z4 „soweit es ausführbar war“ behördlich bestellte oder besonders ernannte Sachverständige.
Andere Behörde nur bei fehlendem Ortsgericht bzw. deutschem Konsul oder unerlangbarer Mitwirkung beider. -/
def sachkunde (ausfuehrbar dauerhaftBestellt gerichtOderKonsul beideNichtVerfuegbar andereBehoerde : Bool) : Bool :=
  !ausfuehrbar || dauerhaftBestellt || gerichtOderKonsul || (beideNichtVerfuegbar && andereBehoerde)

/-- @key p884/t0/z4 „teilweisen Schadens am Schiffe“ bei Besichtigung, Abschätzung und Kostenanschlag.
Nur Zusatzschranke. Ausscheidung betrifft etwaige Schäden durch Abnutzung, Alter, Fäulnis oder Wurmfraß.
Die allgemeine Eignung des Belegs bleibt separat zu prüfen. -/
def zusatz (art : Beleg) (teilschaden ausgeschieden sachkundeErfuellt : Bool) : Bool :=
  match art with
  | .sonstiger => true
  | _ => !teilschaden || (ausgeschieden && sachkundeErfuellt)

theorem nachrang (a : Bool) : sachkunde true false false false a = false := rfl
theorem ausscheidung (s : Bool) : zusatz .kostenanschlag true false s = false := rfl
example : sachkunde true false false true true = true := rfl
example : sachkunde false false false false false = true := rfl
example : zusatz .besichtigung true true false = false := rfl
example : zusatz .abschaetzung true true true = true := rfl

end P884

/- § 885 · https://offenesrecht.at/#/code/einheit/20709 -/
namespace P885

inductive Thema where
  | interesse | verladung | seegefahr | unfall | schadenUndUmfang
  deriving DecidableEq

/-- @key p885/abs1 „eines Teiles dieser Umstände“ und „unbeschadet des Rechtes des Versicherers, das Gegenteil zu beweisen“
@key p885/abs2 „Konnossement nicht vorzulegen“ befreit bei Güterversicherung „nur von dem Nachweise der Verladung“.
Ausgabe als Paar aus Befreiung und fortbestehendem Gegenbeweisrecht. Eigene Befreiung betrifft das jeweils geprüfte Thema. -/
def wirkung (thema : Thema) (eigeneBefreiung gueter verzichtKonnossement : Bool) : Bool × Bool :=
  (eigeneBefreiung || (gueter && verzichtKonnossement && decide (thema = .verladung)), true)

theorem begrenzt (t : Thema) (h : t ≠ .verladung) :
    (wirkung t false true true).1 = false := by simp [wirkung, h]
theorem gegenbeweis (t : Thema) (e g v : Bool) : (wirkung t e g v).2 = true := rfl
example : wirkung .verladung false true true = (true,true) := rfl
example : wirkung .verladung false false true = (false,true) := rfl
example : wirkung .unfall true false false = (true,true) := rfl

end P885

/- § 886 · https://offenesrecht.at/#/code/einheit/13317 -/
/- § 886 UGB, RIS NOR12022423. Abgegrenztes Modell: Versicherung für fremde Rechnung im
   Anwendungsbereich der Seeversicherung. Vertragsanspruch, Ausstellung der Police und
   weitere Prozessvoraussetzungen werden nicht berechnet. -/
namespace P886
inductive Rolle where
  | versicherter | versicherungsnehmer | andere
  deriving DecidableEq

/-- @key p886/abs1
    „stehen die Rechte aus dem Versicherungsvertrage dem Versicherten zu“ -/
def vertraglicherRechtsinhaber : Rolle := .versicherter

/-- @key p886/abs1
    „Die Aushändigung einer Police kann jedoch nur der Versicherungsnehmer verlangen.“ -/
def darfPoliceVerlangen : Rolle → Bool
  | .versicherungsnehmer => true
  | _ => false

/-- Nur die Schranke des Abs. 2, nicht sämtliche Voraussetzungen der Klage/Verfügung. 
    @key p886/abs2
    „wenn er im Besitze einer Police ist“ -/
def polizzenSchrankeUeberwunden (zustimmungDesVersicherungsnehmers polizzenbesitz : Bool) : Bool :=
  zustimmungDesVersicherungsnehmers || polizzenbesitz

theorem rechtsinhaber_nicht_polizzenforderungsberechtigt :
    darfPoliceVerlangen vertraglicherRechtsinhaber = false := by decide
theorem zustimmung_erleichtert (besitz : Bool) :
    polizzenSchrankeUeberwunden true besitz = true := by rfl
example : polizzenSchrankeUeberwunden false false = false := by decide
example : polizzenSchrankeUeberwunden false true = true := by decide
end P886

/- § 887 · https://offenesrecht.at/#/code/einheit/13318 -/
/- § 887 UGB, RIS NOR12022424. Seeversicherung für fremde Rechnung.
   Zustimmung zur Zahlung/Übertragung nach Abs. 2 und Nachweis der Zustimmung zur
   Versicherung nach Abs. 3 sind verschiedene Tatsachen. Keine Feststellung einer
   sonstigen Zahlungspflicht; Abs. 1 erlaubt grundsätzlich die Verfügung im eigenen Namen. -/
namespace P887
/-- @key p887/abs1
    „im eigenen Namen verfügen“. Die Grundregel entscheidet nicht über
    die zusätzliche Schranke für Zahlungsannahme und Rechtsübertragung. -/
def grundsaetzlichImEigenenNamenVerfuegen (istVersicherungsnehmer : Bool) : Bool :=
  istVersicherungsnehmer

/-- @key p887/abs2
    „nur befugt, wenn er im Besitze der Police ist“ -/
def befugnisSchrankeUeberwunden (policeAusgestellt zustimmungDesVersicherten polizzenbesitz : Bool) : Bool :=
  !policeAusgestellt || zustimmungDesVersicherten || polizzenbesitz

/-- Notwendige, nicht hinreichende Voraussetzung der Zahlungspflicht aus Abs. 3. 
    @key p887/abs3
    „wenn dieser ihm gegenüber nachweist, daß der Versicherte seine Zustimmung zu der Versicherung erteilt hat“ -/
def nachweisschrankeUeberwunden (zustimmungZurVersicherungNachgewiesen : Bool) : Bool :=
  zustimmungZurVersicherungNachgewiesen

theorem besitz_ersetzt_keinen_nachweis :
    befugnisSchrankeUeberwunden true false true = true ∧
    nachweisschrankeUeberwunden false = false := by decide
theorem ausgestellte_police_sperrt_ohne_zustimmung_und_besitz :
    befugnisSchrankeUeberwunden true false false = false := by decide
example : befugnisSchrankeUeberwunden false false false = true := by decide
example : befugnisSchrankeUeberwunden true true false = true := by decide
end P887

/- § 888 · https://offenesrecht.at/#/code/einheit/13323 -/
/- § 888 UGB, RIS NOR40120187. Nur Seeversicherung für fremde Rechnung.
   Ein offener Anspruch des Versicherungsnehmers gegen den Versicherten muss den
   versicherten Gegenstand betreffen. Modelliert werden nur die genannten Adressaten
   der Herausgabe und der Rang nach dieser Bestimmung, kein Gesamtverteilungsplan. -/
namespace P888
inductive HerausgabeAn where
  | versicherter | glaeubiger | insolvenzmasse | andere

/-- @key p888
    „bevor er wegen der gegen den Versicherten in bezug auf den versicherten Gegenstand ihm zustehenden Ansprüche befriedigt ist“ -/
def herausgabesperre (offenerSachbezogenerAnspruch : Bool) (an : HerausgabeAn) : Bool :=
  match an with
  | .versicherter | .glaeubiger | .insolvenzmasse => offenerSachbezogenerAnspruch
  | .andere => false

/-- Bei Schaden Vorrang gegenüber Versichertem und dessen Gläubigern an der
    Entschädigungsforderung bzw. nach Einziehung am Erlös. 
    @key p888
    „vorzugsweise vor dem Versicherten und vor dessen Gläubigern“ -/
def vorrangNach888 (schaden offenerSachbezogenerAnspruch : Bool) : Bool :=
  schaden && offenerSachbezogenerAnspruch

theorem geloeschte_forderung_beendet_die_modellierte_sperre (an : HerausgabeAn) :
    herausgabesperre false an = false := by cases an <;> rfl
theorem sperre_ohne_schaden_aber_kein_vorrang :
    herausgabesperre true .insolvenzmasse = true ∧ vorrangNach888 false true = false := by decide
example : vorrangNach888 true true = true := by decide
example : vorrangNach888 true false = false := by decide
end P888

/- § 889 · https://offenesrecht.at/#/code/einheit/13322 -/
/- § 889 UGB, RIS NOR40120188. Modelliert ist allein die Verantwortlichkeit
   aus Abs. 1 in der Seeversicherung für fremde Rechnung. Ob das Recht nach
   § 888 beeinträchtigt ist, kommt als eigenes geprüftes Merkmal hinein.
   Die zivilrechtliche Verweisung des Abs. 2 wird ausdrücklich offengelassen. -/
namespace P889
inductive Gegenpartei where
  | versicherter | glaeubiger | insolvenzmasse | andere
inductive Handlung where
  | zahlung | vertrag | andere

/-- @key p889/abs1
    „das im § 888 bezeichnete Recht des Versicherungsnehmers beeinträchtigt“ -/
def verantwortlichkeitAbs1 (policeNochBeimVersicherungsnehmer rechtNach888Beeintraechtigt : Bool)
    (an : Gegenpartei) (handlung : Handlung) : Bool :=
  let person := match an with
    | .versicherter | .glaeubiger | .insolvenzmasse => true
    | .andere => false
  let akt := match handlung with
    | .zahlung | .vertrag => true
    | .andere => false
  policeNochBeimVersicherungsnehmer && rechtNach888Beeintraechtigt && person && akt

theorem kein_tatbestand_ohne_polizzenbesitz (b : Bool) (an : Gegenpartei) (h : Handlung) :
    verantwortlichkeitAbs1 false b an h = false := by rfl
theorem keine_beeintraechtigung_keine_verantwortlichkeit_nach_abs1
    (p : Bool) (an : Gegenpartei) (h : Handlung) :
    verantwortlichkeitAbs1 p false an h = false := by cases p <;> rfl
example : verantwortlichkeitAbs1 true true .insolvenzmasse .zahlung = true := by decide
example : verantwortlichkeitAbs1 true true .andere .vertrag = false := by decide
end P889

end AustrianLawLean.UGB.SeeversicherungNachweisUndFremdrechnung
