// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Faire Warteschlange';

  @override
  String get notConfigured =>
      'Dieser Build hat keine Serveradresse.\nMit SUPABASE_URL und SUPABASE_ANON_KEY neu bauen.';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache';

  @override
  String get modeLottery => 'Losverfahren';

  @override
  String get modeWeighted => 'Gewichtetes Losverfahren';

  @override
  String get modeFifo => 'Wer zuerst kommt';

  @override
  String get modeLotteryHelp =>
      'Alle melden sich innerhalb eines Zeitraums an, dann folgt eine Verlosung, die jeder prüfen kann. Der Anmeldezeitpunkt spielt keine Rolle.';

  @override
  String get modeWeightedHelp =>
      'Wie das Losverfahren, aber wer in früheren Runden verloren hat, bekommt eine höhere Chance (bis zu 5-fach).';

  @override
  String get modeFifoHelp =>
      'Wer sich zuerst anmeldet, bekommt den ersten Termin. Geeignet, wenn es genug Termine für alle gibt.';

  @override
  String get errNotAllowed => 'Sie haben keine Berechtigung für diese Aktion.';

  @override
  String get errWindowClosed => 'Die Anmelderunde ist geschlossen.';

  @override
  String get errWindowOpen =>
      'Für diesen Dienst ist bereits eine Runde offen. Führen Sie zuerst deren Verlosung durch.';

  @override
  String get errUserNotFound =>
      'Kein Nutzer mit dieser E-Mail. Die Person muss sich zuerst einmal in der App anmelden.';

  @override
  String get errInvalidInput => 'Ungültige Daten. Prüfen Sie die Felder.';

  @override
  String get errSignIn => 'Melden Sie sich zuerst an.';

  @override
  String get errSlugTaken =>
      'Dieser Organisationscode ist vergeben. Wählen Sie einen anderen.';

  @override
  String get errSlugFormat =>
      'Code: englische Kleinbuchstaben, Ziffern und Bindestriche, 3 bis 30 Zeichen.';

  @override
  String get errLogin => 'E-Mail oder Passwort falsch.';

  @override
  String get errOffline => 'Keine Internetverbindung.';

  @override
  String errGeneric(String details) {
    return 'Etwas ist schiefgelaufen: $details';
  }

  @override
  String get modeSeniority => 'Losverfahren mit Wartebonus';

  @override
  String get modeSeniorityHelp =>
      'Ein Losverfahren, aber wer mehrmals hintereinander verloren hat, bekommt beim nächsten Mal einen garantierten Termin. Niemand wartet ewig.';

  @override
  String get errPlanRequired =>
      'Dieser Vergabemodus ist nicht im Tarif Ihrer Organisation enthalten. Bitte zuerst den Tarif upgraden.';

  @override
  String get errNoShowPenalty =>
      'Sie sind zu Ihrem letzten Termin nicht erschienen und können sich daher einige Tage nicht für diesen Dienst anmelden.';

  @override
  String get errIdRequired =>
      'Der Wartebonus-Modus braucht ein Ausweisfeld (z. B. Ausweisnummer), damit jede Person nur einmal gezählt wird.';

  @override
  String get errPlanLimit =>
      'Sie haben das Limit Ihres Tarifs erreicht. Wechseln Sie den Tarif, um mehr hinzuzufügen.';

  @override
  String get plansNameBusiness => 'Business';

  @override
  String get plansSuitsBusiness =>
      'Für große Zentren, die jeden Monat Tausende Kunden bedienen.';

  @override
  String plansMonthly(String n) {
    return 'Bis zu $n Anmeldungen pro Monat';
  }

  @override
  String get plansMonthlyUnlimited => 'Unbegrenzte Anmeldungen';

  @override
  String get plansVolumeNote =>
      'Der Preis folgt Ihrer Größe: Wachsen Ihre Kunden über den Tarif hinaus, wechseln Sie zum nächsten. Kein Kunde wird je abgewiesen.';

  @override
  String usageOf(String used, String limit) {
    return 'Diesen Monat: $used von $limit Anmeldungen';
  }

  @override
  String usageUnlimited(String used) {
    return 'Diesen Monat: $used Anmeldungen';
  }

  @override
  String get usageNear =>
      'Sie haben diesen Monat den Großteil Ihres Tarifs genutzt. Wechseln Sie den Tarif, um weiter Fenster zu öffnen.';

  @override
  String usageGrace(String date) {
    return 'Sie haben das Limit Ihres Tarifs überschritten. Kunden können sich weiter anmelden, und Sie können bis $date neue Fenster öffnen. Danach wechseln Sie den Tarif.';
  }

  @override
  String get usageBlocked =>
      'Sie haben das Limit Ihres Tarifs überschritten. Wechseln Sie den Tarif, um neue Fenster zu öffnen. Offene Fenster und Termine sind nicht betroffen.';

  @override
  String get errStoreUnavailable =>
      'Google Play ist auf diesem Gerät nicht verfügbar. Installieren oder aktualisieren Sie Google Play und versuchen Sie es erneut.';

  @override
  String get homeNavEntries => 'Termine';

  @override
  String get homeNavOrgs => 'Organisat.';

  @override
  String get homeNavAbout => 'Info';

  @override
  String get aboutDeleteAccount => 'Mein Konto löschen';

  @override
  String get aboutDeleteTitle => 'Konto löschen?';

  @override
  String get aboutDeleteBody =>
      'Ihr Konto und Ihre Anmeldungen werden endgültig gelöscht, ebenso jede Organisation, deren einziger Admin Sie sind. Das kann nicht rückgängig gemacht werden.';

  @override
  String get authTagline =>
      'Termine ohne Wettrennen und ohne Zwischenhändler, für jede Organisation mit Kundenterminen.';

  @override
  String get authConfirmSent =>
      'Wir haben einen Bestätigungslink an Ihre E-Mail gesendet. Öffnen Sie ihn auf diesem Handy, dann meldet die App Sie an.';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authEmailInvalid => 'Ungültige E-Mail';

  @override
  String get authPassword => 'Passwort';

  @override
  String authPasswordShort(int count) {
    return 'Mindestens $count Zeichen';
  }

  @override
  String get authSignUp => 'Konto erstellen';

  @override
  String get authSignIn => 'Anmelden';

  @override
  String get authHaveAccount => 'Ich habe ein Konto: anmelden';

  @override
  String get authNoAccount => 'Noch kein Konto: erstellen';

  @override
  String get homeTabExplore => 'Suchen';

  @override
  String get homeTabEntries => 'Meine Termine';

  @override
  String get homeTabOrgs => 'Meine Organisationen';

  @override
  String get homeTabAbout => 'Info';

  @override
  String get homeExploreTitle => 'Organisation finden';

  @override
  String get homeExploreHero =>
      'Hallo! Geben Sie den Code einer Organisation ein, um ihre Dienste zu sehen und sich anzumelden.';

  @override
  String get homeEnterCode => 'Organisationscode eingeben';

  @override
  String get homeEnterCodeHelp =>
      'Die Organisation gibt Ihnen einen Code wie clinic-sami oder einen QR-Code zum Scannen.';

  @override
  String get homeOpen => 'Öffnen';

  @override
  String get homeExploreNote =>
      'Eine App für jede Organisation, besonders nützlich, wenn die Nachfrage die verfügbaren Termine übersteigt. Details unter „Info“.';

  @override
  String get homeEntriesHero =>
      'Alle Termine, für die Sie sich angemeldet haben, und ihr Ergebnis.';

  @override
  String get homeEntriesEmpty =>
      'Sie haben sich noch für keinen Termin angemeldet.';

  @override
  String get homeStatusCancelled => 'Storniert';

  @override
  String homeStatusRegistered(String time) {
    return 'Angemeldet · Verlosung $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Ihr Termin: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Warteliste · Ihr Platz $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organisationen, die Sie verwalten oder in denen Sie arbeiten.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Mitarbeiter';

  @override
  String get homeOrgsEmpty =>
      'Sie verwalten keine Organisation. Wenn Sie Termine an Kunden vergeben, erstellen Sie Ihre eigene.';

  @override
  String get homeCreateOrg => 'Neue Organisation erstellen';

  @override
  String get aboutHero =>
      'Faire Termine: kein Wettrennen, keine Bots, keine Zwischenhändler.';

  @override
  String get aboutWhoTitle => 'Für wen ist diese App?';

  @override
  String get aboutWhoBody =>
      'Für jede Organisation, die Kundentermine vergibt: Klinik, Universität, Schulungszentrum, Geschäft, Servicebüro oder Behörde.';

  @override
  String get aboutWhereTitle => 'Wo hilft sie am meisten?';

  @override
  String get aboutWhereBody =>
      'Wenn die Nachfrage die verfügbaren Termine übersteigt, rennen alle in der ersten Sekunde los, Bots schnappen sich Termine und Zwischenhändler verkaufen sie weiter:';

  @override
  String get aboutWhereList =>
      '• Ein Arzt, der monatelang ausgebucht ist\n• Kursanmeldung mit begrenzten Plätzen\n• Ein limitierter Produktverkauf\n• Ein überlaufener öffentlicher Dienst';

  @override
  String get aboutWhenNotTitle => 'Wann brauchen Sie sie nicht?';

  @override
  String get aboutWhenNotBody =>
      'Wenn Ihre Termine für alle reichen, genügt jede normale Buchungs-App. Sie können hier auch „Wer zuerst kommt“ wählen, dann funktioniert es wie eine normale Buchung.';

  @override
  String get aboutHowTitle => 'Wie funktioniert es?';

  @override
  String get aboutHowBody =>
      '1. Die Organisation öffnet eine Anmelderunde und veröffentlicht vor Anmeldebeginn den Fingerabdruck einer geheimen Zahl.\n2. Jeder meldet sich einmal an, jederzeit während der Runde. Schnelligkeit bringt nichts.\n3. Nach Ende der Runde wird verlost und das Geheimnis enthüllt, sodass jeder die Berechnung auf seinem Handy wiederholen und dasselbe Ergebnis erhalten kann.\n4. Ein Termin gehört seinem Inhaber und ist nicht übertragbar. Wird er storniert, geht er automatisch an den Nächsten in der Reihe.';

  @override
  String get aboutFairTitle =>
      'Warum nicht „Wer zuerst kommt“? Ist die Verlosung fair?';

  @override
  String get aboutFairBody =>
      '• Wenn es weniger Termine als Interessenten gibt, belohnt „Wer zuerst kommt“ Bots, schnelleres Internet und Zwischenhändler, die in der ersten Sekunde alles abgreifen und weiterverkaufen.\n• Bei der Verlosung haben alle, die sich vor der Frist anmelden, exakt die gleiche Chance. Frühes Anmelden bringt nichts, spätes Anmelden kostet nichts; die Frist ist öffentlich.\n• Im gewichteten Modus erhalten frühere Verlierer zusätzliche Chancen, bis zu 5-fach.\n• Jeder kann die Verlosung selbst überprüfen.\n• Gibt es genug Termine für alle, kann die Organisation „Wer zuerst kommt“ wählen.';

  @override
  String get aboutSignOut => 'Abmelden';

  @override
  String get orgTitle => 'Organisation';

  @override
  String get orgNotFound => 'Keine Organisation mit diesem Code.';

  @override
  String get orgYouAdmin => 'Sie verwalten diese Organisation';

  @override
  String get orgYouStaff => 'Sie arbeiten in dieser Organisation';

  @override
  String get orgManage => 'Organisation und Dienste verwalten';

  @override
  String get orgNoServices => 'Noch keine Dienste.';

  @override
  String get orgNoWindow => 'Derzeit keine Anmelderunde';

  @override
  String orgDrawn(String slots) {
    return 'Verlosung erfolgt · $slots Termine';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Anmeldung offen bis $time · $slots Termine · $count angemeldet';
  }

  @override
  String get orgClosed => 'Anmeldung beendet · Verlosung ausstehend';

  @override
  String get orgOpen => 'Offen';

  @override
  String get orgClosedChip => 'Geschlossen';

  @override
  String get winTitle => 'Termine';

  @override
  String get winDrawn => 'Verlosung erfolgt';

  @override
  String get winOpen => 'Anmeldung offen';

  @override
  String get winClosed => 'Anmeldung geschlossen';

  @override
  String winClosesAt(String time) {
    return 'Anmeldeschluss: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Anmeldung geschlossen: $time';
  }

  @override
  String get winCommitLabel =>
      'Fingerabdruck der geheimen Zahl, vor der Anmeldung veröffentlicht';

  @override
  String get winCloseAndAssign => 'Anmeldung schließen und Termine vergeben';

  @override
  String get winCloseAndDraw => 'Anmeldung schließen und verlosen';

  @override
  String get winDrawConfirmTitle => 'Verlosung starten?';

  @override
  String get winDrawConfirmBody =>
      'Die Anmeldung wird sofort geschlossen. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get winDrawDone => 'Verlosung abgeschlossen';

  @override
  String get winCounterCheck => 'Prüfung am Schalter';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Dieses Konto oder diese $idLabel ist bereits angemeldet. Eine Anmeldung pro Person.';
  }

  @override
  String get winIdentifier => 'Kennung';

  @override
  String get winClosedNotRegistered =>
      'Die Anmeldung ist geschlossen. Sie haben sich für diese Runde nicht angemeldet.';

  @override
  String get winRegisterOnce => 'Einmal anmelden';

  @override
  String get winNoRush =>
      'Keine Eile: Wer sich zuerst anmeldet, ist dem Letzten gleichgestellt.';

  @override
  String get winFullName => 'Vollständiger Name';

  @override
  String get winEnterName => 'Namen eingeben';

  @override
  String get winIdentHelper =>
      'Wird als verschlüsselter Fingerabdruck gespeichert, nicht als Nummer. Sie werden am Schalter danach gefragt.';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel eingeben';
  }

  @override
  String get winRegister => 'Anmelden';

  @override
  String get winYouCancelled =>
      'Sie haben Ihre Anmeldung für diese Runde storniert.';

  @override
  String get winCancelConfirmTitle => 'Anmeldung stornieren?';

  @override
  String get winCancelLoseSlot =>
      'Ihr Termin geht an den Nächsten in der Reihe und kann nicht zurückgeholt werden.';

  @override
  String get winCancelNoDraw => 'Sie nehmen nicht an der Verlosung teil.';

  @override
  String get winCancelled => 'Storniert';

  @override
  String get winCancelMine => 'Meine Anmeldung stornieren';

  @override
  String get winYouAreRegistered => 'Sie sind angemeldet';

  @override
  String winDrawAfter(String time) {
    return 'Die Verlosung findet nach $time statt. Schauen Sie dann wieder vorbei, um Ihr Ergebnis zu sehen.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sie haben $count Chancen, weil Sie in früheren Runden nicht gewonnen haben.',
      one: 'Sie haben 1 Chance',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Sie stehen auf der Warteliste';

  @override
  String winWaitlistRank(int rank) {
    return 'Ihr Platz ist $rank. Storniert jemand vor Ihnen, geht sein Termin automatisch an Sie.';
  }

  @override
  String get winYouGotSlot => 'Sie haben einen Termin';

  @override
  String get winShowCode =>
      'Zeigen Sie diesen Code am Schalter. Er ist nicht übertragbar.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Zeigen Sie diesen Code zusammen mit Ihrer $idLabel am Schalter. Er ist nicht übertragbar.';
  }

  @override
  String get winStatAttempts => 'Gesendete Anfragen';

  @override
  String get winStatRegistered => 'Angemeldet';

  @override
  String get winStatRejected => 'Abgelehnte Duplikate';

  @override
  String get winStatSlots => 'Verfügbare Termine';

  @override
  String get winBoardTitle => 'Öffentliches Ergebnis';

  @override
  String get winBoardHint =>
      'Lange auf einen Namen drücken, um seinen Termin zu stornieren (z. B. bei Nichterscheinen).';

  @override
  String get winBoardEmpty => 'Niemand hat sich angemeldet.';

  @override
  String get winStatusCancelled => 'Storniert';

  @override
  String get winStatusWaitlist => 'Warteliste';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Chancen',
      one: '1 Chance',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Sie';

  @override
  String winCancelEntryTitle(String name) {
    return 'Termin von $name stornieren?';
  }

  @override
  String get winCancelEntryBody => 'Er geht an den Nächsten in der Reihe.';

  @override
  String get winVerifyBadCommit =>
      'Die geheime Zahl passt nicht zum vor der Anmeldung veröffentlichten Fingerabdruck.';

  @override
  String get winVerifyOk =>
      'Die geheime Zahl passt zum Fingerabdruck, und die auf Ihrem Handy berechnete Reihenfolge stimmt exakt mit der veröffentlichten überein.';

  @override
  String get winVerifyBadOrder =>
      'Die geheime Zahl ist korrekt, aber die veröffentlichte Reihenfolge stimmt nicht mit der Berechnung überein!';

  @override
  String get winVerifyTitle => 'Vertrauen Sie niemandem: prüfen Sie selbst';

  @override
  String get winVerifyBody =>
      'Dies ist die nach der Verlosung enthüllte geheime Zahl. Ihr Handy berechnet daraus die Reihenfolge, ohne den Server zu fragen.';

  @override
  String get winVerifyButton => 'Auf meinem Handy nachrechnen';

  @override
  String get counterTitle => 'Prüfung am Schalter';

  @override
  String get counterCode => 'Termincode';

  @override
  String counterShownIdent(String idLabel) {
    return 'Vorgezeigte $idLabel';
  }

  @override
  String get counterCheck => 'Prüfen';

  @override
  String get counterValid => 'Gültiger Termin';

  @override
  String get counterNoMatch =>
      'Keine Übereinstimmung: Der Code ist falsch, storniert oder gehört nicht zu dieser Person.';

  @override
  String get adminNewOrg => 'Neue Organisation';

  @override
  String get adminNewOrgIntro =>
      'Die App eignet sich für jede Organisation, die Termine vergibt. Am meisten hilft sie, wenn die Nachfrage nach Ihren Terminen Ihre Kapazität übersteigt: Die Verlosung beendet das Wettrennen, Bot-Buchungen und den Weiterverkauf von Terminen.';

  @override
  String get adminOrgDetails => 'Angaben zur Organisation';

  @override
  String get adminOrgName => 'Name der Organisation';

  @override
  String get adminOrgNameHint => 'Praxis Dr. Sami';

  @override
  String get adminEnterName => 'Namen eingeben';

  @override
  String get adminShareCode => 'Freigabecode';

  @override
  String get adminShareCodeHelper => 'Kunden geben diesen Code ein';

  @override
  String get adminSlugInvalid =>
      'Englische Kleinbuchstaben, Ziffern und Bindestriche (3–30)';

  @override
  String get adminShortDescOptional => 'Kurzbeschreibung (optional)';

  @override
  String get adminCreate => 'Erstellen';

  @override
  String get adminShareTitle => 'Teilen Sie Ihre Organisation mit Kunden';

  @override
  String get adminShareHint =>
      'Kunden geben diesen Code unter „Organisation finden“ ein.';

  @override
  String get adminServices => 'Dienste';

  @override
  String get adminNoServices => 'Noch keine Dienste';

  @override
  String get adminEdit => 'Bearbeiten';

  @override
  String get adminOpenWindowTooltip => 'Anmelderunde öffnen';

  @override
  String get adminAddService => 'Dienst hinzufügen';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Mitarbeiter prüfen Termine am Schalter und stornieren Nichterschienene. Admins verwalten alles. Die Person muss sich einmal in der App angemeldet haben, bevor sie hinzugefügt wird.';

  @override
  String get adminEmail => 'E-Mail';

  @override
  String get adminRoleStaff => 'Mitarbeiter';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Kunde';

  @override
  String get adminAdded => 'Hinzugefügt';

  @override
  String get adminAdd => 'Hinzufügen';

  @override
  String get adminNewService => 'Neuer Dienst';

  @override
  String get adminEditService => 'Dienst bearbeiten';

  @override
  String get adminServiceDetails => 'Angaben zum Dienst';

  @override
  String get adminServiceName => 'Name des Dienstes';

  @override
  String get adminServiceNameHint => 'Erstbesuch';

  @override
  String get adminBranchOptional => 'Filiale oder Standort (optional)';

  @override
  String get adminDescOptional => 'Beschreibung (optional)';

  @override
  String get adminAllocationMode => 'Wie Termine vergeben werden';

  @override
  String get adminPreventDuplicates => 'Doppelte Anmeldung verhindern';

  @override
  String get adminPreventDuplicatesHelp =>
      'Immer: eine Anmeldung pro Konto. Sie können zusätzlich eine Nummer verlangen, die am Schalter geprüft wird, damit sich niemand mit mehreren Konten anmeldet.';

  @override
  String get adminRequireId => 'Ausweisnummer vom Kunden verlangen';

  @override
  String get adminFieldName => 'Feldname';

  @override
  String get adminFieldNameHint =>
      'Ausweisnummer, Aktennummer, Matrikelnummer…';

  @override
  String get adminEnterFieldName => 'Feldnamen eingeben';

  @override
  String get adminSave => 'Speichern';

  @override
  String get adminSaved => 'Gespeichert';

  @override
  String adminWindowTitle(String name) {
    return 'Runde: $name';
  }

  @override
  String get adminWhenCloses => 'Wann endet die Anmeldung?';

  @override
  String get adminFifoCloseHint =>
      'Sie können Termine auch früher auf der Rundenseite vergeben.';

  @override
  String get adminLotteryCloseHint =>
      'Tippen Sie dann auf der Rundenseite auf „Verlosen“. Sie können auch früher verlosen.';

  @override
  String get adminSlotsToHandOut => 'Zu vergebende Termine';

  @override
  String adminFromDay(String date) {
    return 'Ab $date';
  }

  @override
  String get adminDaysCount => 'Anzahl der Tage';

  @override
  String adminFromTime(String time) {
    return 'Von $time';
  }

  @override
  String adminToTime(String time) {
    return 'Bis $time';
  }

  @override
  String get adminSlotLength => 'Termindauer';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gesamt: $count Termine',
      one: 'Gesamt: 1 Termin',
      zero: 'Keine Termine',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Der erste Termin muss nach Anmeldeschluss liegen.';

  @override
  String adminMaxSlots(int max) {
    return 'Höchstens $max Termine pro Runde.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count weitere';
  }

  @override
  String get adminRegistrationOpened => 'Anmeldung geöffnet';

  @override
  String get adminOpenAndPublish =>
      'Anmeldung öffnen und Fingerabdruck des Geheimnisses veröffentlichen';

  @override
  String get plansNameFree => 'Kostenlos';

  @override
  String get plansNameFair => 'Fair';

  @override
  String get plansNameSeniority => 'Wartebonus';

  @override
  String get plansTitle => 'Tarife & Preise';

  @override
  String get plansHero =>
      'Die Organisation bezahlt den Tarif. Kunden melden sich immer kostenlos an.';

  @override
  String plansCurrentIs(String plan) {
    return 'Aktueller Tarif: $plan';
  }

  @override
  String get plansCurrent => 'Aktueller Tarif';

  @override
  String get plansUpgrade => 'Upgraden';

  @override
  String get plansChoose => 'Auswählen';

  @override
  String plansUpgraded(String plan) {
    return 'Ihre Organisation nutzt jetzt den Tarif $plan';
  }

  @override
  String get plansFreePrice => 'Kostenlos';

  @override
  String plansPerMonth(String price) {
    return '$price / Monat';
  }

  @override
  String get plansSuitsFree =>
      'Für Orte, an denen die Nachfrage die Termine selten übersteigt: Wer zuerst kommt, mahlt zuerst.';

  @override
  String get plansSuitsFair =>
      'Für stark gefragte Orte, an denen um Termine gerannt wird: Ein faires, überprüfbares Losverfahren beendet das Wettrennen und die Bots.';

  @override
  String get plansSuitsSeniority =>
      'Für knappe Termine, bei denen manche immer wieder verlieren: Wer am längsten gewartet hat, kommt garantiert dran.';

  @override
  String get plansFeatFifo => 'Wer zuerst kommt, mahlt zuerst';

  @override
  String get plansFeatOneEntry => 'Eine Anmeldung pro Ausweis';

  @override
  String get plansFeatSlotOwner =>
      'Termin an den Inhaber gebunden, am Schalter geprüft';

  @override
  String get plansFeatReassign =>
      'Stornierte Termine werden automatisch neu vergeben';

  @override
  String get plansFeatLottery =>
      'Losverfahren: kein Wettrennen in der ersten Sekunde';

  @override
  String get plansFeatWeighted =>
      'Gewichtetes Losverfahren (Prioritätsgruppen haben mehr Chancen)';

  @override
  String get plansFeatVerifiable =>
      'Überprüfbare Ziehung, die jeder nachprüfen kann';

  @override
  String get plansFeatNoSprint =>
      'Kein Sprint in der Sekunde, in der die Anmeldung öffnet';

  @override
  String get plansFeatBots => 'Bots bekommen nur eine Anmeldung, wie alle';

  @override
  String get plansFeatSeniority =>
      'Losverfahren mit Wartebonus: nach N Niederlagen in Folge ein garantierter Termin';

  @override
  String get plansFeatNoShow => 'Nichterscheinende 14 Tage gesperrt';

  @override
  String get plansCompareTitle => 'Fairer Vergleich';

  @override
  String get plansRowPrice => 'Kostenlose Anmeldung für Kunden';

  @override
  String get plansRowOneEntry => 'Eine Anmeldung pro Person';

  @override
  String get plansRowNoRace => 'Kein Wettrennen um die erste Sekunde';

  @override
  String get plansRowBots => 'Bots haben keinen Vorteil';

  @override
  String get plansRowVerifiable => 'Ergebnis überprüfbar';

  @override
  String get plansRowPriority => 'Belohnt, wer gewartet hat';

  @override
  String get plansRowLosers =>
      'Garantierter Termin nach wiederholten Niederlagen';

  @override
  String get plansRowNoShow => 'Strafe bei Nichterscheinen';

  @override
  String get plansCompareLegend =>
      '✓ enthalten · ◐ teilweise (gewichtetes Losverfahren gibt mehr Chancen, keine Garantie) · ✗ nicht enthalten';

  @override
  String get plansNote =>
      'Kunden melden sich immer kostenlos an. Abos verlängern sich monatlich über Google Play und sind jederzeit kündbar.';

  @override
  String get plansTestMode => 'Testmodus: keine echte Zahlung';

  @override
  String get adminPlanTitle => 'Tarif';

  @override
  String get adminPlanHelp =>
      'Ihr Tarif bestimmt, welche Vergabemodi Ihre Dienste nutzen können.';

  @override
  String get adminPlansButton => 'Tarife & Preise';

  @override
  String adminNeedsPlan(String plan) {
    return 'erfordert $plan';
  }

  @override
  String get adminSeniorTitle => 'Wartebonus';

  @override
  String get adminSeniorAfter => 'Niederlagen bis zum garantierten Termin';

  @override
  String get adminSeniorAfterHelp =>
      'Wer so viele Ziehungen in Folge verloren hat, bekommt zuerst einen Termin (2–10).';

  @override
  String get adminSeniorShare => 'Max. % garantierter Termine';

  @override
  String get adminSeniorShareHelp =>
      'Der Rest wird wie gewohnt verlost (10–100).';

  @override
  String get adminSeniorDays => 'Tage, bis Niederlagen verfallen';

  @override
  String get adminSeniorDaysHelp =>
      'Ältere Niederlagen zählen nicht mehr (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Wer seinen Termin verpasst, wird 14 Tage gesperrt; das Personal markiert Nichterscheinen am Schalter.';

  @override
  String get adminSeniorNeedsId =>
      'Für den Wartebonus erforderlich, damit Niederlagen der Person folgen.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Geben Sie eine ganze Zahl von $min bis $max ein';
  }

  @override
  String get aboutPlansTitle => 'Tarife';

  @override
  String get aboutPlansBody =>
      'Organisationen wählen einen Tarif; Kunden melden sich immer kostenlos an.';

  @override
  String get aboutPlanFree => 'wer zuerst kommt, mahlt zuerst.';

  @override
  String get aboutPlanFair =>
      'pro Monat: Losverfahren, gewichtetes Losverfahren, überprüfbare Ziehung, kein Wettrennen, Bots nur eine Anmeldung.';

  @override
  String get aboutPlanSeniority =>
      'pro Monat: alles aus Fair plus garantierter Termin nach wiederholten Niederlagen und Sperre bei Nichterscheinen.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Wartebonus: Wer $after Ziehungen in Folge verloren hat, bekommt diesmal einen garantierten Termin. Bis zu $share % der Termine gehen an die am längsten Wartenden, der Rest per Los.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sie haben $n Runden gewartet.',
      one: 'Sie haben $n Runde gewartet.',
      zero: 'Sie haben noch keine Ziehung verloren.',
    );
    return '$_temp0 Nach $after Niederlagen in Folge ist Ihr Termin garantiert.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n von $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Sie haben in dieser Runde Anspruch auf einen garantierten Termin (bis zu $share % der Termine gehen an die am längsten Wartenden).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Wartebonus · $n Runden gewartet',
      one: 'Wartebonus · $n Runde gewartet',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Mit Wartebonus markierte Zeilen stehen zuerst (meiste Niederlagen zuerst), danach alle anderen nach Los-Wert. Die Prüfung berechnet auch das neu.';

  @override
  String get counterMarkNoShow => 'Als nicht erschienen markieren';

  @override
  String get counterNoShowTitle => 'Als nicht erschienen markieren?';

  @override
  String get counterNoShowBody =>
      'Nur verwenden, wenn die Person nicht gekommen ist. Im Wartebonus-Modus wird sie 14 Tage für diesen Dienst gesperrt.';

  @override
  String get counterNoShowDone => 'Als nicht erschienen markiert';

  @override
  String get counterNoShowFailed => 'Kein passender Termin zum Markieren';
}
