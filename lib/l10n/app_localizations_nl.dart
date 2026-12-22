// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Eerlijke Wachtrij';

  @override
  String get notConfigured =>
      'Deze build heeft geen serveradres.\nBouw opnieuw met SUPABASE_URL en SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Kopiëren';

  @override
  String get copied => 'Gekopieerd';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get cancel => 'Annuleren';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get language => 'Taal';

  @override
  String get systemLanguage => 'Apparaattaal';

  @override
  String get modeLottery => 'Loting';

  @override
  String get modeWeighted => 'Gewogen loting';

  @override
  String get modeFifo => 'Wie het eerst komt, het eerst maalt';

  @override
  String get modeLotteryHelp =>
      'Iedereen schrijft zich in tijdens een periode, daarna volgt een loting die iedereen kan controleren. Het tijdstip van inschrijven maakt niet uit.';

  @override
  String get modeWeightedHelp =>
      'Zoals de loting, maar wie in eerdere vensters verloor, krijgt een grotere kans (tot 5 keer).';

  @override
  String get modeFifoHelp =>
      'Wie zich het eerst inschrijft, krijgt het eerste tijdslot. Geschikt als er genoeg tijdsloten voor iedereen zijn.';

  @override
  String get errNotAllowed => 'Je hebt geen toestemming voor deze actie.';

  @override
  String get errWindowClosed => 'Het inschrijfvenster is gesloten.';

  @override
  String get errWindowOpen =>
      'Deze dienst heeft al een open venster. Voer eerst de loting daarvan uit.';

  @override
  String get errUserNotFound =>
      'Geen gebruiker met dit e-mailadres. Die moet eerst één keer inloggen in de app.';

  @override
  String get errInvalidInput => 'Ongeldige gegevens. Controleer de velden.';

  @override
  String get errSignIn => 'Log eerst in.';

  @override
  String get errSlugTaken =>
      'Deze organisatiecode is al bezet. Kies een andere.';

  @override
  String get errSlugFormat =>
      'Code: kleine Latijnse letters, cijfers en koppeltekens, 3 tot 30 tekens.';

  @override
  String get errLogin => 'Onjuist e-mailadres of wachtwoord.';

  @override
  String get errOffline => 'Geen internetverbinding.';

  @override
  String errGeneric(String details) {
    return 'Er ging iets mis: $details';
  }

  @override
  String get modeSeniority => 'Loting met wachtanciënniteit';

  @override
  String get modeSeniorityHelp =>
      'Een loting, maar wie meerdere keren op rij verloor, krijgt de volgende keer een gegarandeerd tijdslot. Niemand wacht eindeloos.';

  @override
  String get errPlanRequired =>
      'Deze toewijzingsmodus zit niet in het abonnement van je organisatie. Upgrade eerst het abonnement.';

  @override
  String get errNoShowPenalty =>
      'Je bent niet op je laatste afspraak verschenen, dus je kunt je een paar dagen niet voor deze dienst inschrijven.';

  @override
  String get errIdRequired =>
      'De anciënniteitsmodus heeft een ID-veld nodig (bijv. BSN) zodat elke persoon één keer telt.';

  @override
  String get errPlanLimit =>
      'U hebt de limiet van uw abonnement bereikt. Upgrade het abonnement om meer toe te voegen.';

  @override
  String get plansNameBusiness => 'Zakelijk';

  @override
  String get plansSuitsBusiness =>
      'Voor grote centra die elke maand duizenden klanten helpen.';

  @override
  String plansMonthly(String n) {
    return 'Tot $n aanmeldingen per maand';
  }

  @override
  String get plansMonthlyUnlimited => 'Onbeperkt aanmeldingen';

  @override
  String get plansVolumeNote =>
      'De prijs groeit met u mee: als uw klanten uw abonnement ontgroeien, gaat u naar het volgende. Er wordt nooit een klant geweigerd.';

  @override
  String usageOf(String used, String limit) {
    return 'Deze maand: $used van $limit aanmeldingen';
  }

  @override
  String usageUnlimited(String used) {
    return 'Deze maand: $used aanmeldingen';
  }

  @override
  String get usageNear =>
      'U hebt deze maand het grootste deel van uw abonnement gebruikt. Upgrade om vensters te blijven openen.';

  @override
  String usageGrace(String date) {
    return 'U bent over de limiet van uw abonnement. Klanten kunnen zich nog aanmelden en u kunt tot $date nieuwe vensters openen. Daarna upgraden.';
  }

  @override
  String get usageBlocked =>
      'U bent over de limiet van uw abonnement. Upgrade om nieuwe vensters te openen. Open vensters en afspraken blijven ongewijzigd.';

  @override
  String get errStoreUnavailable =>
      'Google Play is niet beschikbaar op dit apparaat. Installeer of update Google Play en probeer het opnieuw.';

  @override
  String get homeNavEntries => 'Afspraken';

  @override
  String get homeNavOrgs => 'Organisaties';

  @override
  String get homeNavAbout => 'Over';

  @override
  String get aboutDeleteAccount => 'Mijn account verwijderen';

  @override
  String get aboutDeleteTitle => 'Account verwijderen?';

  @override
  String get aboutDeleteBody =>
      'Je account en inschrijvingen worden definitief verwijderd, net als elke organisatie waarvan jij de enige beheerder bent. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get authTagline =>
      'Afspraken zonder wedloop of tussenhandelaars, voor elke organisatie die klanten inplant.';

  @override
  String get authConfirmSent =>
      'We hebben een bevestigingslink naar je e-mail gestuurd. Open die op deze telefoon en de app logt je in.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailInvalid => 'Ongeldig e-mailadres';

  @override
  String get authPassword => 'Wachtwoord';

  @override
  String authPasswordShort(int count) {
    return 'Minimaal $count tekens';
  }

  @override
  String get authSignUp => 'Account aanmaken';

  @override
  String get authSignIn => 'Inloggen';

  @override
  String get authHaveAccount => 'Ik heb een account: inloggen';

  @override
  String get authNoAccount => 'Nog geen account: aanmaken';

  @override
  String get homeTabExplore => 'Zoeken';

  @override
  String get homeTabEntries => 'Mijn afspraken';

  @override
  String get homeTabOrgs => 'Mijn organisaties';

  @override
  String get homeTabAbout => 'Over';

  @override
  String get homeExploreTitle => 'Zoek een organisatie';

  @override
  String get homeExploreHero =>
      'Hallo! Voer de code van een organisatie in om de diensten te zien en je in te schrijven.';

  @override
  String get homeEnterCode => 'Voer de organisatiecode in';

  @override
  String get homeEnterCodeHelp =>
      'De organisatie geeft je een code zoals clinic-sami, of een QR-code om te scannen.';

  @override
  String get homeOpen => 'Openen';

  @override
  String get homeExploreNote =>
      'Een algemene app voor elke organisatie, het nuttigst als de vraag groter is dan het aantal tijdsloten. Details bij \"Over\".';

  @override
  String get homeEntriesHero =>
      'Elke afspraak waarvoor je je hebt ingeschreven, en het resultaat.';

  @override
  String get homeEntriesEmpty =>
      'Je hebt je nog niet voor een afspraak ingeschreven.';

  @override
  String get homeStatusCancelled => 'Geannuleerd';

  @override
  String homeStatusRegistered(String time) {
    return 'Ingeschreven · loting $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Je afspraak: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Wachtlijst · jouw plek $rank';
  }

  @override
  String get homeOrgsHero => 'Organisaties die je beheert of waar je werkt.';

  @override
  String get homeRoleAdmin => 'Beheerder';

  @override
  String get homeRoleStaff => 'Medewerker';

  @override
  String get homeOrgsEmpty =>
      'Je beheert geen organisatie. Plan je afspraken voor klanten? Maak dan je eigen organisatie aan.';

  @override
  String get homeCreateOrg => 'Nieuwe organisatie aanmaken';

  @override
  String get aboutHero =>
      'Eerlijke afspraken: geen wedloop, geen bots, geen tussenhandelaars.';

  @override
  String get aboutWhoTitle => 'Voor wie is deze app?';

  @override
  String get aboutWhoBody =>
      'Voor elke organisatie die afspraken met klanten maakt: een kliniek, universiteit, opleidingscentrum, winkel, servicebalie of overheidsinstantie.';

  @override
  String get aboutWhereTitle => 'Waar helpt het het meest?';

  @override
  String get aboutWhereBody =>
      'Als de vraag groter is dan het aantal tijdsloten, racen mensen in de eerste seconde, pakken bots de tijdsloten en verkopen tussenhandelaars ze door:';

  @override
  String get aboutWhereList =>
      '• Een arts die maanden vooruit volgeboekt is\n• Inschrijving voor vakken met beperkte plaatsen\n• Een gelimiteerde productlancering\n• Een drukke openbare dienst';

  @override
  String get aboutWhenNotTitle => 'Wanneer heb je het niet nodig?';

  @override
  String get aboutWhenNotBody =>
      'Als er genoeg tijdsloten voor iedereen zijn, volstaat elke gewone boekingsapp. Je kunt hier ook \"Wie het eerst komt, het eerst maalt\" kiezen; dan werkt het als gewoon boeken.';

  @override
  String get aboutHowTitle => 'Hoe werkt het?';

  @override
  String get aboutHowBody =>
      '1. De organisatie opent een inschrijfvenster en publiceert vóór de start een vingerafdruk van een geheim getal.\n2. Iedereen schrijft zich één keer in, op elk moment binnen het venster. Snelheid helpt niet.\n3. Na sluiting volgt de loting en wordt het geheim onthuld, zodat iedereen de berekening op zijn telefoon kan herhalen en hetzelfde resultaat krijgt.\n4. Een afspraak hoort bij de eigenaar en is niet overdraagbaar. Bij annulering gaat ze automatisch naar de volgende in de rij.';

  @override
  String get aboutFairTitle =>
      'Waarom niet wie het eerst komt? Is de loting eerlijk?';

  @override
  String get aboutFairBody =>
      '• Als er minder tijdsloten dan aanvragers zijn, beloont \'wie het eerst komt\' bots, sneller internet en tussenhandelaars die in de eerste seconde alles pakken en doorverkopen.\n• Bij de loting heeft iedereen die zich vóór de deadline inschrijft precies dezelfde kans. Vroeg inschrijven levert niets op en later inschrijven kost niets; de deadline is openbaar.\n• In de gewogen modus krijgen wie eerder verloor extra kansen, tot 5x.\n• Iedereen kan de loting zelf controleren.\n• Zijn er genoeg tijdsloten voor iedereen, dan kan de organisatie \"Wie het eerst komt, het eerst maalt\" kiezen.';

  @override
  String get aboutSignOut => 'Uitloggen';

  @override
  String get orgTitle => 'Organisatie';

  @override
  String get orgNotFound => 'Geen organisatie met deze code.';

  @override
  String get orgYouAdmin => 'Jij beheert deze organisatie';

  @override
  String get orgYouStaff => 'Jij werkt bij deze organisatie';

  @override
  String get orgManage => 'Organisatie en diensten beheren';

  @override
  String get orgNoServices => 'Nog geen diensten.';

  @override
  String get orgNoWindow => 'Momenteel geen inschrijfvenster';

  @override
  String orgDrawn(String slots) {
    return 'Loting uitgevoerd · $slots tijdsloten';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Inschrijving open tot $time · $slots tijdsloten · $count ingeschreven';
  }

  @override
  String get orgClosed => 'Inschrijving afgelopen · wacht op loting';

  @override
  String get orgOpen => 'Open';

  @override
  String get orgClosedChip => 'Gesloten';

  @override
  String get winTitle => 'Afspraken';

  @override
  String get winDrawn => 'Loting uitgevoerd';

  @override
  String get winOpen => 'Inschrijving open';

  @override
  String get winClosed => 'Inschrijving gesloten';

  @override
  String winClosesAt(String time) {
    return 'Inschrijving sluit: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Inschrijving gesloten: $time';
  }

  @override
  String get winCommitLabel =>
      'Vingerafdruk van het geheime getal, gepubliceerd vóór de inschrijving';

  @override
  String get winCloseAndAssign =>
      'Inschrijving sluiten en tijdsloten toewijzen';

  @override
  String get winCloseAndDraw => 'Inschrijving sluiten en loting uitvoeren';

  @override
  String get winDrawConfirmTitle => 'Loting uitvoeren?';

  @override
  String get winDrawConfirmBody =>
      'De inschrijving sluit direct. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get winDrawDone => 'Loting voltooid';

  @override
  String get winCounterCheck => 'Controle aan de balie';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Dit account of $idLabel is al ingeschreven. Eén inschrijving per persoon.';
  }

  @override
  String get winIdentifier => 'identificatie';

  @override
  String get winClosedNotRegistered =>
      'De inschrijving is gesloten. Je hebt je niet ingeschreven voor dit venster.';

  @override
  String get winRegisterOnce => 'Schrijf je één keer in';

  @override
  String get winNoRush =>
      'Geen haast nodig: wie zich als eerste inschrijft, staat gelijk aan de laatste.';

  @override
  String get winFullName => 'Volledige naam';

  @override
  String get winEnterName => 'Voer je naam in';

  @override
  String get winIdentHelper =>
      'Opgeslagen als versleutelde vingerafdruk, niet als nummer. Er wordt aan de balie om gevraagd.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Voer $idLabel in';
  }

  @override
  String get winRegister => 'Inschrijven';

  @override
  String get winYouCancelled =>
      'Je hebt je inschrijving voor dit venster geannuleerd.';

  @override
  String get winCancelConfirmTitle => 'Inschrijving annuleren?';

  @override
  String get winCancelLoseSlot =>
      'Je tijdslot gaat naar de volgende in de rij en kan niet worden teruggehaald.';

  @override
  String get winCancelNoDraw => 'Je doet niet mee aan de loting.';

  @override
  String get winCancelled => 'Geannuleerd';

  @override
  String get winCancelMine => 'Mijn inschrijving annuleren';

  @override
  String get winYouAreRegistered => 'Je bent ingeschreven';

  @override
  String winDrawAfter(String time) {
    return 'De loting vindt plaats na $time. Kom dan terug voor je resultaat.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je hebt $count kansen omdat je in eerdere vensters niet won.',
      one: 'Je hebt 1 kans',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Je staat op de wachtlijst';

  @override
  String winWaitlistRank(int rank) {
    return 'Je staat op plek $rank. Als iemand vóór je annuleert, gaat diens tijdslot automatisch naar jou.';
  }

  @override
  String get winYouGotSlot => 'Je hebt een afspraak';

  @override
  String get winShowCode =>
      'Toon deze code aan de balie. Hij kan niet aan iemand anders worden overgedragen.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Toon deze code samen met je $idLabel aan de balie. Hij kan niet aan iemand anders worden overgedragen.';
  }

  @override
  String get winStatAttempts => 'Verzonden verzoeken';

  @override
  String get winStatRegistered => 'Ingeschreven';

  @override
  String get winStatRejected => 'Dubbele geweigerd';

  @override
  String get winStatSlots => 'Beschikbare tijdsloten';

  @override
  String get winBoardTitle => 'Openbaar resultaat';

  @override
  String get winBoardHint =>
      'Houd een naam ingedrukt om de afspraak te annuleren (bijv. niet verschenen).';

  @override
  String get winBoardEmpty => 'Niemand heeft zich ingeschreven.';

  @override
  String get winStatusCancelled => 'Geannuleerd';

  @override
  String get winStatusWaitlist => 'Wachtlijst';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kansen',
      one: '1 kans',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Jij';

  @override
  String winCancelEntryTitle(String name) {
    return 'Afspraak van $name annuleren?';
  }

  @override
  String get winCancelEntryBody => 'Deze gaat naar de volgende in de rij.';

  @override
  String get winVerifyBadCommit =>
      'Het geheime getal komt niet overeen met de vingerafdruk die vóór de inschrijving werd gepubliceerd.';

  @override
  String get winVerifyOk =>
      'Het geheime getal komt overeen met de vingerafdruk, en de volgorde berekend op je telefoon komt exact overeen met de gepubliceerde.';

  @override
  String get winVerifyBadOrder =>
      'Het geheime getal klopt, maar de gepubliceerde volgorde komt niet overeen met de berekening!';

  @override
  String get winVerifyTitle => 'Vertrouw niemand: controleer het zelf';

  @override
  String get winVerifyBody =>
      'Dit is het geheime getal dat na de loting is onthuld. Je telefoon berekent er de volgorde mee zonder de server te raadplegen.';

  @override
  String get winVerifyButton => 'Opnieuw berekenen op mijn telefoon';

  @override
  String get counterTitle => 'Controle aan de balie';

  @override
  String get counterCode => 'Afspraakcode';

  @override
  String counterShownIdent(String idLabel) {
    return 'Getoond $idLabel';
  }

  @override
  String get counterCheck => 'Controleren';

  @override
  String get counterValid => 'Geldige afspraak';

  @override
  String get counterNoMatch =>
      'Geen match: de code is onjuist, geannuleerd of hoort niet bij deze persoon.';

  @override
  String get adminNewOrg => 'Nieuwe organisatie';

  @override
  String get adminNewOrgIntro =>
      'De app werkt voor elke organisatie die afspraken plant. Hij helpt het meest als de vraag naar je tijdsloten groter is dan wat je aankunt: de loting maakt een einde aan de wedloop, botboekingen en het doorverkopen van tijdsloten.';

  @override
  String get adminOrgDetails => 'Organisatiegegevens';

  @override
  String get adminOrgName => 'Naam van de organisatie';

  @override
  String get adminOrgNameHint => 'Kliniek van dr. Sami';

  @override
  String get adminEnterName => 'Voer de naam in';

  @override
  String get adminShareCode => 'Deelcode';

  @override
  String get adminShareCodeHelper => 'Klanten typen deze code';

  @override
  String get adminSlugInvalid =>
      'Kleine Latijnse letters, cijfers en koppeltekens (3–30)';

  @override
  String get adminShortDescOptional => 'Korte beschrijving (optioneel)';

  @override
  String get adminCreate => 'Aanmaken';

  @override
  String get adminShareTitle => 'Deel je organisatie met klanten';

  @override
  String get adminShareHint =>
      'Klanten typen deze code bij \"Zoek een organisatie\".';

  @override
  String get adminServices => 'Diensten';

  @override
  String get adminNoServices => 'Nog geen diensten';

  @override
  String get adminEdit => 'Bewerken';

  @override
  String get adminOpenWindowTooltip => 'Inschrijfvenster openen';

  @override
  String get adminAddService => 'Dienst toevoegen';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Medewerkers controleren afspraken aan de balie en annuleren no-shows. Beheerders beheren alles. De persoon moet één keer in de app inloggen voordat je die kunt toevoegen.';

  @override
  String get adminEmail => 'E-mail';

  @override
  String get adminRoleStaff => 'Medewerker';

  @override
  String get adminRoleAdmin => 'Beheerder';

  @override
  String get adminRoleCustomer => 'Klant';

  @override
  String get adminAdded => 'Toegevoegd';

  @override
  String get adminAdd => 'Toevoegen';

  @override
  String get adminNewService => 'Nieuwe dienst';

  @override
  String get adminEditService => 'Dienst bewerken';

  @override
  String get adminServiceDetails => 'Dienstgegevens';

  @override
  String get adminServiceName => 'Naam van de dienst';

  @override
  String get adminServiceNameHint => 'Eerste bezoek';

  @override
  String get adminBranchOptional => 'Vestiging of locatie (optioneel)';

  @override
  String get adminDescOptional => 'Beschrijving (optioneel)';

  @override
  String get adminAllocationMode => 'Hoe tijdsloten worden toegewezen';

  @override
  String get adminPreventDuplicates => 'Dubbele inschrijving voorkomen';

  @override
  String get adminPreventDuplicatesHelp =>
      'Altijd: één inschrijving per account. Je kunt ook een nummer vereisen dat aan de balie wordt gecontroleerd, zodat één persoon zich niet met meerdere accounts kan inschrijven.';

  @override
  String get adminRequireId => 'Klant om een ID-nummer vragen';

  @override
  String get adminFieldName => 'Veldnaam';

  @override
  String get adminFieldNameHint => 'ID-nummer, dossiernummer, studentnummer…';

  @override
  String get adminEnterFieldName => 'Voer de veldnaam in';

  @override
  String get adminSave => 'Opslaan';

  @override
  String get adminSaved => 'Opgeslagen';

  @override
  String adminWindowTitle(String name) {
    return 'Venster: $name';
  }

  @override
  String get adminWhenCloses => 'Wanneer sluit de inschrijving?';

  @override
  String get adminFifoCloseHint =>
      'Je kunt tijdsloten ook eerder uitdelen via de vensterpagina.';

  @override
  String get adminLotteryCloseHint =>
      'Druk daarna op \"Loting uitvoeren\" op de vensterpagina. Je kunt die ook eerder uitvoeren.';

  @override
  String get adminSlotsToHandOut => 'Uit te delen tijdsloten';

  @override
  String adminFromDay(String date) {
    return 'Vanaf $date';
  }

  @override
  String get adminDaysCount => 'Aantal dagen';

  @override
  String adminFromTime(String time) {
    return 'Van $time';
  }

  @override
  String adminToTime(String time) {
    return 'Tot $time';
  }

  @override
  String get adminSlotLength => 'Duur van een tijdslot';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Totaal: $count tijdsloten',
      one: 'Totaal: 1 tijdslot',
      zero: 'Geen tijdsloten',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Het eerste tijdslot moet na het sluiten van de inschrijving liggen.';

  @override
  String adminMaxSlots(int max) {
    return 'Maximaal $max tijdsloten per venster.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count meer';
  }

  @override
  String get adminRegistrationOpened => 'Inschrijving geopend';

  @override
  String get adminOpenAndPublish =>
      'Inschrijving openen en vingerafdruk van het geheim publiceren';

  @override
  String get plansNameFree => 'Gratis';

  @override
  String get plansNameFair => 'Eerlijk';

  @override
  String get plansNameSeniority => 'Anciënniteit';

  @override
  String get plansTitle => 'Abonnementen en prijzen';

  @override
  String get plansHero =>
      'De organisatie betaalt het abonnement. Klanten schrijven zich altijd gratis in.';

  @override
  String plansCurrentIs(String plan) {
    return 'Huidig abonnement: $plan';
  }

  @override
  String get plansCurrent => 'Huidig abonnement';

  @override
  String get plansUpgrade => 'Upgraden';

  @override
  String get plansChoose => 'Kiezen';

  @override
  String plansUpgraded(String plan) {
    return 'Je organisatie heeft nu het abonnement $plan';
  }

  @override
  String get plansFreePrice => 'Gratis';

  @override
  String plansPerMonth(String price) {
    return '$price / maand';
  }

  @override
  String get plansSuitsFree =>
      'Voor plekken waar de vraag zelden groter is dan het aantal tijdsloten: wie het eerst komt, het eerst maalt.';

  @override
  String get plansSuitsFair =>
      'Voor drukke plekken waar mensen racen om tijdsloten: een eerlijke, controleerbare loting maakt een eind aan de race en de bots.';

  @override
  String get plansSuitsSeniority =>
      'Voor schaarse tijdsloten waar sommigen steeds verliezen: wie het langst wachtte, krijgt gegarandeerd een beurt.';

  @override
  String get plansFeatFifo => 'Wie het eerst komt, het eerst maalt';

  @override
  String get plansFeatOneEntry => 'Eén inschrijving per ID';

  @override
  String get plansFeatSlotOwner =>
      'Tijdslot gekoppeld aan de eigenaar, gecontroleerd aan de balie';

  @override
  String get plansFeatReassign =>
      'Geannuleerde tijdsloten automatisch opnieuw toegewezen';

  @override
  String get plansFeatLottery => 'Loting: geen race in de eerste seconde';

  @override
  String get plansFeatWeighted =>
      'Gewogen loting (voorrangsgroepen krijgen meer kansen)';

  @override
  String get plansFeatVerifiable =>
      'Controleerbare trekking die iedereen kan nagaan';

  @override
  String get plansFeatNoSprint =>
      'Geen sprint op de seconde dat de inschrijving opent';

  @override
  String get plansFeatBots =>
      'Bots krijgen maar één inschrijving, net als iedereen';

  @override
  String get plansFeatSeniority =>
      'Loting met wachtanciënniteit: na N verliezen op rij een gegarandeerd tijdslot';

  @override
  String get plansFeatNoShow =>
      'Wie niet komt opdagen, wordt 14 dagen geblokkeerd';

  @override
  String get plansCompareTitle => 'Eerlijke vergelijking';

  @override
  String get plansRowPrice => 'Gratis inschrijving voor klanten';

  @override
  String get plansRowOneEntry => 'Eén inschrijving per persoon';

  @override
  String get plansRowNoRace => 'Geen race om de eerste seconde';

  @override
  String get plansRowBots => 'Bots hebben geen voordeel';

  @override
  String get plansRowVerifiable => 'Uitslag is controleerbaar';

  @override
  String get plansRowPriority => 'Beloont wie heeft gewacht';

  @override
  String get plansRowLosers => 'Gegarandeerd tijdslot na herhaald verlies';

  @override
  String get plansRowNoShow => 'Sanctie bij niet verschijnen';

  @override
  String get plansCompareLegend =>
      '✓ inbegrepen · ◐ deels (gewogen loting geeft meer kansen, geen garantie) · ✗ niet inbegrepen';

  @override
  String get plansNote =>
      'Klanten schrijven zich altijd gratis in. Abonnementen worden maandelijks verlengd via Google Play en zijn altijd opzegbaar.';

  @override
  String get plansTestMode => 'Testmodus: geen echte betaling';

  @override
  String get adminPlanTitle => 'Abonnement';

  @override
  String get adminPlanHelp =>
      'Je abonnement bepaalt welke toewijzingsmodi je diensten kunnen gebruiken.';

  @override
  String get adminPlansButton => 'Abonnementen en prijzen';

  @override
  String adminNeedsPlan(String plan) {
    return 'vereist $plan';
  }

  @override
  String get adminSeniorTitle => 'Wachtanciënniteit';

  @override
  String get adminSeniorAfter => 'Verliezen vóór een gegarandeerd tijdslot';

  @override
  String get adminSeniorAfterHelp =>
      'Wie zoveel trekkingen op rij verloor, krijgt als eerste een tijdslot (2–10).';

  @override
  String get adminSeniorShare => 'Max. % gegarandeerde tijdsloten';

  @override
  String get adminSeniorShareHelp =>
      'De rest wordt zoals gewoonlijk verloot (10–100).';

  @override
  String get adminSeniorDays => 'Dagen voordat verliezen vervallen';

  @override
  String get adminSeniorDaysHelp =>
      'Oudere verliezen tellen niet meer mee (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Wie zijn tijdslot mist, wordt 14 dagen geblokkeerd; medewerkers registreren niet-verschijnen aan de balie.';

  @override
  String get adminSeniorNeedsId =>
      'Verplicht voor anciënniteit, zodat verliezen bij de persoon blijven.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Voer een geheel getal in van $min tot $max';
  }

  @override
  String get aboutPlansTitle => 'Abonnementen';

  @override
  String get aboutPlansBody =>
      'Organisaties kiezen een abonnement; klanten schrijven zich altijd gratis in.';

  @override
  String get aboutPlanFree => 'wie het eerst komt, het eerst maalt.';

  @override
  String get aboutPlanFair =>
      'per maand: loting, gewogen loting, controleerbare trekking, geen race, bots krijgen één inschrijving.';

  @override
  String get aboutPlanSeniority =>
      'per maand: alles uit Eerlijk plus een gegarandeerd tijdslot na herhaald verlies en een blokkade bij niet verschijnen.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Wachtanciënniteit: wie $after trekkingen op rij verloor, krijgt deze keer een gegarandeerd tijdslot. Tot $share% van de tijdsloten gaat naar wie het langst wacht, de rest via loting.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Je hebt $n rondes gewacht.',
      one: 'Je hebt $n ronde gewacht.',
      zero: 'Je hebt nog geen trekking verloren.',
    );
    return '$_temp0 Na $after verliezen op rij is je tijdslot gegarandeerd.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n van $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Je komt deze ronde in aanmerking voor een gegarandeerd tijdslot (tot $share% van de tijdsloten gaat naar wie het langst wacht).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Anciënniteit · $n rondes gewacht',
      one: 'Anciënniteit · $n ronde gewacht',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Rijen gemarkeerd met Anciënniteit staan eerst (meeste verliezen eerst), daarna alle anderen op lotingsscore. De controle berekent dit ook opnieuw.';

  @override
  String get counterMarkNoShow => 'Markeren als niet verschenen';

  @override
  String get counterNoShowTitle => 'Markeren als niet verschenen?';

  @override
  String get counterNoShowBody =>
      'Gebruik dit alleen als de persoon niet is gekomen. In de anciënniteitsmodus wordt die 14 dagen voor deze dienst geblokkeerd.';

  @override
  String get counterNoShowDone => 'Gemarkeerd als niet verschenen';

  @override
  String get counterNoShowFailed => 'Geen passende afspraak om te markeren';
}
