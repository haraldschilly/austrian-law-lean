import AustrianLawLean.FHG.Studienberechtigung
import AustrianLawLean.FHG.Grade
import AustrianLawLean.FHG.Akkreditierung
import AustrianLawLean.FHG.Hochschullehrgang
import AustrianLawLean.FHG.Kollegium
import AustrianLawLean.FHG.Aufnahme
import AustrianLawLean.FHG.Gesamtpruefung

/-!
# Fragen: Fachhochschule, Zugang, Organisation und Lehrgänge

Beispielfragen an die Module zu §§ 5 bis 11, 13a und 16 Fachhochschulgesetz. Die Antworten gelten im Modell (siehe die Dateiköpfe) und
für die dort genannte Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FHGOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Studienberechtigung und Aufnahme -/

/-- **Frage:** Sie haben keine Reifeprüfung und werden am 15. März 2026 zwanzig. Das Studium ist eingerichtet, Sie streben die Zulassung an
und haben Ihre berufliche Vorbildung nachgewiesen. Können Sie schon am 14. März 2026 zur Studienberechtigungsprüfung zugelassen werden?
**Antwort:** Nein. Sie müssen das 20. Lebensjahr vollendet haben. Das ist erst an Ihrem Geburtstag der Fall. -/
theorem frage_studienberechtigung_vor_zwanzig :
    AustrianLawLean.FHG.Studienberechtigung.zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 14⟩ .ja = .nein ∧
    AustrianLawLean.FHG.Studienberechtigung.zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 15⟩ .ja = .ja := by decide

/-- **Frage:** Sie haben eine Prüfung der Studienberechtigungsprüfung zweimal nicht bestanden. Ist Ihr nächster Antritt kommissionell?
**Antwort:** Ja. Die letzte zulässige Wiederholung findet vor einer Kommission statt. -/
theorem frage_studienberechtigung_dritter_antritt : AustrianLawLean.FHG.Studienberechtigung.antritt 2 = .kommissionell := by decide

/-- **Frage:** Eine Fachhochschule verlangt von Ihnen 20 Euro Gebühr für das Aufnahmeverfahren. Müssen Sie zahlen?
**Antwort:** Nein. Für das Aufnahmeverfahren sind keine Gebühren zu entrichten. -/
theorem frage_aufnahmegebuehr : AustrianLawLean.FHG.Aufnahme.gebuehrZulaessig 2000 = false := by decide

/-- **Frage:** Sie erfahren am 15. März 2026 das Ergebnis des Aufnahmeverfahrens einer Fachhochschule. Erst am 16. Juni 2026 verlangen Sie
Einsicht in Ihre Unterlagen, ohne die Fragen zur persönlichen Eignung. Muss die Fachhochschule sie Ihnen noch gewähren?
**Antwort:** Nein. Die drei Monate endeten am Montag, dem 15. Juni 2026. -/
theorem frage_einsicht_zu_spaet :
    AustrianLawLean.FHG.Aufnahme.einsicht false ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    AustrianLawLean.FHG.Aufnahme.einsicht false ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel

/-! ## Grade und Nostrifizierung -/

/-- **Frage:** Sie haben Ihren Antrag auf Nostrifizierung bei einem Fachhochschul-Kollegium zurückgezogen. Die Nostrifizierung ist für Ihren
Beruf zwingend erforderlich. Dürfen Sie denselben Antrag 2026 bei einem anderen Kollegium einbringen?
**Antwort:** Nein. Nach der Zurückziehung ist das unzulässig. -/
theorem frage_nostrifizierung_zweitantrag :
    AustrianLawLean.FHG.Grade.antragZulaessig true false true ⟨2026, 1, 1⟩ = some false := by decide

/-- **Frage:** Sie haben für Ihre Nostrifizierung die Taxe von 150 Euro bezahlt und ziehen den Antrag zurück. Verfällt die Taxe?
**Antwort:** Ja. Sie verfällt, wenn der Antrag abgewiesen oder zurückgezogen wird. -/
theorem frage_taxe_verfaellt :
    AustrianLawLean.FHG.Grade.taxeCent ⟨2026, 1, 1⟩ = some 15000 ∧
    AustrianLawLean.FHG.Grade.taxeVerfallen .abgewiesen = some true ∧
    AustrianLawLean.FHG.Grade.taxeVerfallen .zurueckgezogen = some true := by decide

/-! ## Lehrende und Akkreditierung -/

/-- **Frage:** Sie sind im Ruhestand, unterrichten ausschließlich an einer Fachhochschule und halten nach Ihrem Lehrauftrag von 2026 sieben
Semesterwochenstunden. Gelten Sie als nebenberuflich tätig?
**Antwort:** Nein. Mehr als sechs Semesterwochenstunden schließen das aus. -/
theorem frage_nebenberuflich_sieben :
    AustrianLawLean.FHG.Akkreditierung.nebenberuflich true 70 false true ⟨2026, 9, 1⟩ = some false := by decide

/-- **Frage:** Sie wollen im August 2026 eine neue Fachhochschule mit zwei Bachelorstudiengängen und einem Masterstudiengang akkreditieren
lassen. Genügt diese Zahl?
**Antwort:** Nein. Es braucht zwei Bachelorstudiengänge und zwei darauf aufbauende Masterstudiengänge. -/
theorem frage_akkreditierung_ein_master :
    AustrianLawLean.FHG.Akkreditierung.studiengaenge 2 1 true none ⟨2026, 8, 1⟩ = some .nein := by decide

/-! ## Kollegium -/

/-- **Frage:** An Ihrer Fachhochschule gibt es nur vier Studiengangsleitungen. Hat das Kollegium trotzdem 18 Mitglieder?
**Antwort:** Ja. Die zwei fehlenden Sitze gehen an das Lehr- und Forschungspersonal. -/
theorem frage_kollegium_vier_leitungen :
    (AustrianLawLean.FHG.Kollegium.sitze 4).summe = 18 ∧ (AustrianLawLean.FHG.Kollegium.sitze 4).lehrpersonal = 8 := by decide

/-- **Frage:** Sie studieren an einer Fachhochschule, und Ihr Studium ist nicht gemeinsam mit einer Universität oder Pädagogischen Hochschule
eingerichtet. Können Sie gegen eine Entscheidung der Studiengangsleitung sofort das Bundesverwaltungsgericht anrufen?
**Antwort:** Nein. Der im Gesetz genannte Weg ist die Beschwerde an das Kollegium. -/
theorem frage_beschwerde_studentin :
    AustrianLawLean.FHG.Kollegium.beschwerde false true .studiengangsleitung .studierende = some .kollegium := by decide

/-- **Frage:** Sie studieren an einer Fachhochschule, und Ihr Studium ist nicht gemeinsam mit einer Universität oder Pädagogischen Hochschule
eingerichtet. Das Kollegium hat Ihre Beschwerde gegen die Studiengangsleitung abgewiesen. Können Sie dann vor ein Gericht gehen?
**Antwort:** Ja. Nach der Rechtsprechung schützen Sie bei Streit aus dem Ausbildungsverhältnis die ordentlichen Gerichte. -/
theorem frage_gericht_nach_kollegium :
    AustrianLawLean.FHG.Kollegium.gerichtNachKollegium false .studierende = some .ordentlicheGerichte := by decide

/-! ## Hochschullehrgänge und Prüfungen -/

/-- **Frage:** Sie besuchen 2026 einen Hochschullehrgang mit 59 ECTS, für den kein akademischer Grad vorgesehen ist. Kann Ihnen die
Bezeichnung „Akademische …“ oder „Akademischer …“ verliehen werden?
**Antwort:** Nein. Dafür muss der Lehrgang mindestens 60 ECTS umfassen. -/
theorem frage_akademische_59 :
    AustrianLawLean.FHG.Hochschullehrgang.akademischeBezeichnung false 59 ⟨2026, 1, 1⟩ = some false ∧
    AustrianLawLean.FHG.Hochschullehrgang.akademischeBezeichnung false 60 ⟨2026, 1, 1⟩ = some true := by decide

/-- **Frage:** Sie haben einen facheinschlägigen Fachhochschul-Bachelor, aber keine Berufserfahrung. Können Sie 2026 zu einem
Hochschullehrgang mit Masterabschluss zugelassen werden?
**Antwort:** Offen. Der Gesetzestext lässt offen, ob die mehrjährige Berufserfahrung auch bei diesem Bachelor nötig ist. Die Erläuterungen
zum Gesetz sprechen dafür. -/
theorem frage_master_ohne_erfahrung :
    AustrianLawLean.FHG.Hochschullehrgang.zulassungMaster .fhBachelorFacheinschlaegig .sonstiger .nein ⟨2026, 1, 1⟩ = some .offen := by
  decide

/-- **Frage:** Ihre Online-Prüfung an der Fachhochschule bricht 2026 wegen eines technischen Problems ab, an dem Sie nicht schuld sind. Zählt
sie als Prüfungsantritt?
**Antwort:** Nein. Die Prüfung ist abzubrechen und nicht anzurechnen. -/
theorem frage_fh_online_abbruch : AustrianLawLean.FHG.Aufnahme.nichtAnrechnen true false ⟨2026, 1, 1⟩ = some true := by decide

/-- **Frage:** Sie legen 2026 die Gesamtprüfung eines Fachhochschul-Bachelorstudiums ab. Gehört neben dem Gespräch über Ihre Bachelorarbeiten
auch das Gespräch über deren Querverbindungen zum Curriculum dazu?
**Antwort:** Ja. Beides ist ein Teil der Prüfung. -/
theorem frage_gesamtpruefung_bachelor :
    AustrianLawLean.FHG.Gesamtpruefung.teile .bachelor ⟨2026, 1, 1⟩ = some [.gespraechBachelorarbeiten, .querverbindungen] := by decide

end AustrianLawLean.Fragen.FHGOrganisation
