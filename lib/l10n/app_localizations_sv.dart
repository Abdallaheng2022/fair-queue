// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'Rättvis kö';

  @override
  String get notConfigured =>
      'Den här versionen saknar serveradress.\nBygg om med SUPABASE_URL och SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Kopiera';

  @override
  String get copied => 'Kopierat';

  @override
  String get retry => 'Försök igen';

  @override
  String get cancel => 'Avbryt';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get language => 'Språk';

  @override
  String get systemLanguage => 'Enhetens språk';

  @override
  String get modeLottery => 'Lottning';

  @override
  String get modeWeighted => 'Viktad lottning';

  @override
  String get modeFifo => 'Först till kvarn';

  @override
  String get modeLotteryHelp =>
      'Alla registrerar sig under en period, sedan en lottning som vem som helst kan kontrollera. Registreringstiden spelar ingen roll.';

  @override
  String get modeWeightedHelp =>
      'Som lottningen, men den som förlorat i tidigare fönster får större chans (upp till 5 gånger).';

  @override
  String get modeFifoHelp =>
      'Den som registrerar sig först får den första tiden. Passar när det finns tider för alla.';

  @override
  String get errNotAllowed => 'Du har inte behörighet för den här åtgärden.';

  @override
  String get errWindowClosed => 'Registreringsfönstret är stängt.';

  @override
  String get errWindowOpen =>
      'Tjänsten har redan ett öppet fönster. Kör dess lottning först.';

  @override
  String get errUserNotFound =>
      'Ingen användare med den e-postadressen. Personen måste logga in i appen en gång först.';

  @override
  String get errInvalidInput => 'Ogiltiga uppgifter. Kontrollera fälten.';

  @override
  String get errSignIn => 'Logga in först.';

  @override
  String get errSlugTaken =>
      'Den här organisationskoden är upptagen. Välj en annan.';

  @override
  String get errSlugFormat =>
      'Kod: små engelska bokstäver, siffror och bindestreck, 3 till 30 tecken.';

  @override
  String get errLogin => 'Fel e-post eller lösenord.';

  @override
  String get errOffline => 'Ingen internetanslutning.';

  @override
  String errGeneric(String details) {
    return 'Något gick fel: $details';
  }

  @override
  String get modeSeniority => 'Lottning med väntetid';

  @override
  String get modeSeniorityHelp =>
      'En lottning, men den som har förlorat flera gånger i rad får en garanterad tid nästa gång. Ingen väntar för evigt.';

  @override
  String get errPlanRequired =>
      'Det här fördelningssättet ingår inte i organisationens plan. Uppgradera planen först.';

  @override
  String get errNoShowPenalty =>
      'Du missade din senaste bokning, så du kan inte registrera dig för den här tjänsten under några dagar.';

  @override
  String get errIdRequired =>
      'Väntetidsläget kräver ett ID-fält (t.ex. personnummer) så att varje person räknas en gång.';

  @override
  String get errPlanLimit =>
      'Du har nått gränsen för din plan. Uppgradera planen för att lägga till fler.';

  @override
  String get plansNameBusiness => 'Företag';

  @override
  String get plansSuitsBusiness =>
      'För stora center som betjänar tusentals kunder varje månad.';

  @override
  String plansMonthly(String n) {
    return 'Upp till $n anmälningar i månaden';
  }

  @override
  String get plansMonthlyUnlimited => 'Obegränsat antal anmälningar';

  @override
  String get plansVolumeNote =>
      'Priset följer er storlek: när kunderna växer ur planen går ni till nästa. Ingen kund nekas någonsin.';

  @override
  String usageOf(String used, String limit) {
    return 'Denna månad: $used av $limit anmälningar';
  }

  @override
  String usageUnlimited(String used) {
    return 'Denna månad: $used anmälningar';
  }

  @override
  String get usageNear =>
      'Ni har använt större delen av planen denna månad. Uppgradera för att fortsätta öppna fönster.';

  @override
  String usageGrace(String date) {
    return 'Ni har passerat planens gräns. Kunder kan fortfarande anmäla sig och ni kan öppna nya fönster till $date. Uppgradera sedan.';
  }

  @override
  String get usageBlocked =>
      'Ni har passerat planens gräns. Uppgradera för att öppna nya fönster. Öppna fönster och bokningar påverkas inte.';

  @override
  String get errStoreUnavailable =>
      'Google Play är inte tillgängligt på den här enheten. Installera eller uppdatera Google Play och försök igen.';

  @override
  String get homeNavEntries => 'Bokningar';

  @override
  String get homeNavOrgs => 'Org.';

  @override
  String get homeNavAbout => 'Om';

  @override
  String get aboutDeleteAccount => 'Radera mitt konto';

  @override
  String get aboutDeleteTitle => 'Radera ditt konto?';

  @override
  String get aboutDeleteBody =>
      'Ditt konto och dina registreringar raderas permanent, liksom varje organisation där du är enda administratör. Det går inte att ångra.';

  @override
  String get authTagline =>
      'Bokningar utan rusning och mellanhänder, för alla organisationer som bokar kunder.';

  @override
  String get authConfirmSent =>
      'Vi har skickat en bekräftelselänk till din e-post. Öppna den på den här telefonen så loggar appen in dig.';

  @override
  String get authEmail => 'E-post';

  @override
  String get authEmailInvalid => 'Ogiltig e-post';

  @override
  String get authPassword => 'Lösenord';

  @override
  String authPasswordShort(int count) {
    return 'Minst $count tecken';
  }

  @override
  String get authSignUp => 'Skapa konto';

  @override
  String get authSignIn => 'Logga in';

  @override
  String get authHaveAccount => 'Jag har ett konto: logga in';

  @override
  String get authNoAccount => 'Inget konto än: skapa ett';

  @override
  String get homeTabExplore => 'Sök';

  @override
  String get homeTabEntries => 'Mina bokningar';

  @override
  String get homeTabOrgs => 'Mina org.';

  @override
  String get homeTabAbout => 'Om';

  @override
  String get homeExploreTitle => 'Hitta en organisation';

  @override
  String get homeExploreHero =>
      'Hej! Ange en organisations kod för att se dess tjänster och registrera dig.';

  @override
  String get homeEnterCode => 'Ange organisationskoden';

  @override
  String get homeEnterCodeHelp =>
      'Organisationen ger dig en kod som clinic-sami, eller en QR-kod att skanna.';

  @override
  String get homeOpen => 'Öppna';

  @override
  String get homeExploreNote =>
      'En allmän app för alla organisationer, mest användbar när efterfrågan överstiger antalet tider. Mer under \"Om\".';

  @override
  String get homeEntriesHero =>
      'Alla tider du registrerat dig för och deras resultat.';

  @override
  String get homeEntriesEmpty =>
      'Du har inte registrerat dig för någon tid än.';

  @override
  String get homeStatusCancelled => 'Avbokad';

  @override
  String homeStatusRegistered(String time) {
    return 'Registrerad · lottning $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Din tid: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Väntelista · din plats $rank';
  }

  @override
  String get homeOrgsHero => 'Organisationer du hanterar eller arbetar på.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Personal';

  @override
  String get homeOrgsEmpty =>
      'Du hanterar ingen organisation. Om du bokar tider åt kunder, skapa din egen.';

  @override
  String get homeCreateOrg => 'Skapa en ny organisation';

  @override
  String get aboutHero =>
      'Rättvisa tider: ingen rusning, inga botar, inga mellanhänder.';

  @override
  String get aboutWhoTitle => 'Vem är appen till för?';

  @override
  String get aboutWhoBody =>
      'Alla organisationer som bokar tider åt kunder: en klinik, ett universitet, ett utbildningscenter, en butik, ett servicekontor eller en myndighet.';

  @override
  String get aboutWhereTitle => 'Var gör den störst nytta?';

  @override
  String get aboutWhereBody =>
      'När efterfrågan överstiger antalet tider rusar folk i första sekunden, botar tar tiderna och mellanhänder säljer dem vidare:';

  @override
  String get aboutWhereList =>
      '• En läkare som är fullbokad i månader\n• Kursanmälan med begränsat antal platser\n• En begränsad produktlansering\n• En överbelastad offentlig tjänst';

  @override
  String get aboutWhenNotTitle => 'När behöver du den inte?';

  @override
  String get aboutWhenNotBody =>
      'Om tiderna räcker till alla duger vilken vanlig bokningsapp som helst. Du kan också välja \"först till kvarn\" här så fungerar det som vanlig bokning.';

  @override
  String get aboutHowTitle => 'Hur fungerar det?';

  @override
  String get aboutHowBody =>
      '1. Organisationen öppnar ett registreringsfönster och publicerar ett fingeravtryck av ett hemligt tal innan registreringen börjar.\n2. Alla registrerar sig en gång, när som helst under fönstret. Snabbhet hjälper inte.\n3. När fönstret stängts körs lottningen och det hemliga talet avslöjas, så vem som helst kan räkna om på sin telefon och få samma resultat.\n4. En tid tillhör sin ägare och kan inte överlåtas. Om den avbokas går den automatiskt till nästa i kön.';

  @override
  String get aboutFairTitle =>
      'Varför inte först till kvarn? Är lottningen rättvis?';

  @override
  String get aboutFairBody =>
      '• När tiderna är färre än de sökande gynnar först till kvarn botar, snabbare internet och mellanhänder som tar alla tider i första sekunden och säljer dem vidare.\n• I lottningen har alla som registrerar sig före sista dagen exakt samma chans. Att registrera sig tidigt ger inget och att registrera sig sent förlorar inget; sista tiden är offentlig.\n• I viktat läge får de som förlorat tidigare extra chanser, upp till 5x.\n• Vem som helst kan själv kontrollera lottningen.\n• Om det finns tider för alla kan organisationen välja \"först till kvarn\".';

  @override
  String get aboutSignOut => 'Logga ut';

  @override
  String get orgTitle => 'Organisation';

  @override
  String get orgNotFound => 'Ingen organisation med den koden.';

  @override
  String get orgYouAdmin => 'Du hanterar den här organisationen';

  @override
  String get orgYouStaff => 'Du arbetar på den här organisationen';

  @override
  String get orgManage => 'Hantera organisation och tjänster';

  @override
  String get orgNoServices => 'Inga tjänster än.';

  @override
  String get orgNoWindow => 'Inget registreringsfönster just nu';

  @override
  String orgDrawn(String slots) {
    return 'Lottning klar · $slots tider';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Registrering öppen till $time · $slots tider · $count registrerade';
  }

  @override
  String get orgClosed => 'Registreringen avslutad · väntar på lottning';

  @override
  String get orgOpen => 'Öppen';

  @override
  String get orgClosedChip => 'Stängd';

  @override
  String get winTitle => 'Tider';

  @override
  String get winDrawn => 'Lottning klar';

  @override
  String get winOpen => 'Registrering öppen';

  @override
  String get winClosed => 'Registrering stängd';

  @override
  String winClosesAt(String time) {
    return 'Registreringen stänger: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Registreringen stängde: $time';
  }

  @override
  String get winCommitLabel =>
      'Fingeravtryck av det hemliga talet, publicerat före registreringen';

  @override
  String get winCloseAndAssign => 'Stäng registreringen och fördela tider';

  @override
  String get winCloseAndDraw => 'Stäng registreringen och kör lottningen';

  @override
  String get winDrawConfirmTitle => 'Köra lottningen?';

  @override
  String get winDrawConfirmBody =>
      'Registreringen stängs omedelbart. Det går inte att ångra.';

  @override
  String get winDrawDone => 'Lottningen är klar';

  @override
  String get winCounterCheck => 'Kontroll vid disken';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Det här kontot eller $idLabel är redan registrerat. En registrering per person.';
  }

  @override
  String get winIdentifier => 'identifierare';

  @override
  String get winClosedNotRegistered =>
      'Registreringen är stängd. Du registrerade dig inte i det här fönstret.';

  @override
  String get winRegisterOnce => 'Registrera dig en gång';

  @override
  String get winNoRush =>
      'Ingen brådska: den första som registrerar sig är likställd med den sista.';

  @override
  String get winFullName => 'Fullständigt namn';

  @override
  String get winEnterName => 'Ange ditt namn';

  @override
  String get winIdentHelper =>
      'Sparas som ett krypterat fingeravtryck, inte som ett nummer. Du blir tillfrågad om det vid disken.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Ange $idLabel';
  }

  @override
  String get winRegister => 'Registrera';

  @override
  String get winYouCancelled =>
      'Du avbröt din registrering i det här fönstret.';

  @override
  String get winCancelConfirmTitle => 'Avbryta registreringen?';

  @override
  String get winCancelLoseSlot =>
      'Din tid går till nästa i kön och kan inte återfås.';

  @override
  String get winCancelNoDraw => 'Du kommer inte att delta i lottningen.';

  @override
  String get winCancelled => 'Avbruten';

  @override
  String get winCancelMine => 'Avbryt min registrering';

  @override
  String get winYouAreRegistered => 'Du är registrerad';

  @override
  String winDrawAfter(String time) {
    return 'Lottningen körs efter $time. Kom tillbaka då för att se ditt resultat.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count chanser eftersom du inte vann i tidigare fönster.',
      one: 'Du har 1 chans',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Du står på väntelistan';

  @override
  String winWaitlistRank(int rank) {
    return 'Din plats är $rank. Om någon före dig avbokar går tiden automatiskt till dig.';
  }

  @override
  String get winYouGotSlot => 'Du har en tid';

  @override
  String get winShowCode =>
      'Visa den här koden vid disken. Den kan inte överlåtas till någon annan.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Visa den här koden tillsammans med ditt $idLabel vid disken. Den kan inte överlåtas till någon annan.';
  }

  @override
  String get winStatAttempts => 'Skickade förfrågningar';

  @override
  String get winStatRegistered => 'Registrerade';

  @override
  String get winStatRejected => 'Avvisade dubbletter';

  @override
  String get winStatSlots => 'Lediga tider';

  @override
  String get winBoardTitle => 'Offentligt resultat';

  @override
  String get winBoardHint =>
      'Håll ned ett namn för att avboka personens tid (t.ex. uteblev).';

  @override
  String get winBoardEmpty => 'Ingen registrerade sig.';

  @override
  String get winStatusCancelled => 'Avbokad';

  @override
  String get winStatusWaitlist => 'Väntelista';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chanser',
      one: '1 chans',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Du';

  @override
  String winCancelEntryTitle(String name) {
    return 'Avboka ${name}s tid?';
  }

  @override
  String get winCancelEntryBody => 'Den går till nästa i kön.';

  @override
  String get winVerifyBadCommit =>
      'Det hemliga talet matchar inte fingeravtrycket som publicerades före registreringen.';

  @override
  String get winVerifyOk =>
      'Det hemliga talet matchar fingeravtrycket, och ordningen som räknats ut på din telefon stämmer exakt med den publicerade.';

  @override
  String get winVerifyBadOrder =>
      'Det hemliga talet är rätt, men den publicerade ordningen stämmer inte med uträkningen!';

  @override
  String get winVerifyTitle => 'Lita inte på någon: kontrollera själv';

  @override
  String get winVerifyBody =>
      'Det här är det hemliga talet som avslöjades efter lottningen. Din telefon räknar ut ordningen från det utan att fråga servern.';

  @override
  String get winVerifyButton => 'Räkna om på min telefon';

  @override
  String get counterTitle => 'Kontroll vid disken';

  @override
  String get counterCode => 'Bokningskod';

  @override
  String counterShownIdent(String idLabel) {
    return 'Uppvisat $idLabel';
  }

  @override
  String get counterCheck => 'Kontrollera';

  @override
  String get counterValid => 'Giltig tid';

  @override
  String get counterNoMatch =>
      'Ingen träff: koden är fel, avbokad eller tillhör inte den här personen.';

  @override
  String get adminNewOrg => 'Ny organisation';

  @override
  String get adminNewOrgIntro =>
      'Appen fungerar för alla organisationer som bokar tider. Den gör störst nytta när efterfrågan på dina tider överstiger vad du kan ta emot: lottningen stoppar rusningen, botbokningar och vidareförsäljning av tider.';

  @override
  String get adminOrgDetails => 'Organisationsuppgifter';

  @override
  String get adminOrgName => 'Organisationens namn';

  @override
  String get adminOrgNameHint => 'Dr Samis klinik';

  @override
  String get adminEnterName => 'Ange namnet';

  @override
  String get adminShareCode => 'Delningskod';

  @override
  String get adminShareCodeHelper => 'Kunderna skriver den här koden';

  @override
  String get adminSlugInvalid =>
      'Små engelska bokstäver, siffror och bindestreck (3–30)';

  @override
  String get adminShortDescOptional => 'Kort beskrivning (valfritt)';

  @override
  String get adminCreate => 'Skapa';

  @override
  String get adminShareTitle => 'Dela din organisation med kunder';

  @override
  String get adminShareHint =>
      'Kunderna skriver den här koden under \"Hitta en organisation\".';

  @override
  String get adminServices => 'Tjänster';

  @override
  String get adminNoServices => 'Inga tjänster än';

  @override
  String get adminEdit => 'Redigera';

  @override
  String get adminOpenWindowTooltip => 'Öppna ett registreringsfönster';

  @override
  String get adminAddService => 'Lägg till tjänst';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Personalen kontrollerar tider vid disken och avbokar de som uteblir. Administratörer hanterar allt. Personen måste logga in i appen en gång innan den kan läggas till.';

  @override
  String get adminEmail => 'E-post';

  @override
  String get adminRoleStaff => 'Personal';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Kund';

  @override
  String get adminAdded => 'Tillagd';

  @override
  String get adminAdd => 'Lägg till';

  @override
  String get adminNewService => 'Ny tjänst';

  @override
  String get adminEditService => 'Redigera tjänst';

  @override
  String get adminServiceDetails => 'Tjänstens uppgifter';

  @override
  String get adminServiceName => 'Tjänstens namn';

  @override
  String get adminServiceNameHint => 'Första besöket';

  @override
  String get adminBranchOptional => 'Filial eller plats (valfritt)';

  @override
  String get adminDescOptional => 'Beskrivning (valfritt)';

  @override
  String get adminAllocationMode => 'Hur tider fördelas';

  @override
  String get adminPreventDuplicates => 'Förhindra dubbelregistrering';

  @override
  String get adminPreventDuplicatesHelp =>
      'Alltid: en registrering per konto. Du kan också kräva ett nummer som kontrolleras vid disken, så att en person inte kan registrera sig med flera konton.';

  @override
  String get adminRequireId => 'Be kunden om ett ID-nummer';

  @override
  String get adminFieldName => 'Fältnamn';

  @override
  String get adminFieldNameHint =>
      'Personnummer, journalnummer, studentnummer…';

  @override
  String get adminEnterFieldName => 'Ange fältnamnet';

  @override
  String get adminSave => 'Spara';

  @override
  String get adminSaved => 'Sparat';

  @override
  String adminWindowTitle(String name) {
    return 'Fönster: $name';
  }

  @override
  String get adminWhenCloses => 'När stänger registreringen?';

  @override
  String get adminFifoCloseHint =>
      'Du kan också dela ut tider tidigare från fönstrets sida.';

  @override
  String get adminLotteryCloseHint =>
      'Tryck sedan på \"Kör lottningen\" på fönstrets sida. Du kan också köra den tidigare.';

  @override
  String get adminSlotsToHandOut => 'Tider att dela ut';

  @override
  String adminFromDay(String date) {
    return 'Från $date';
  }

  @override
  String get adminDaysCount => 'Antal dagar';

  @override
  String adminFromTime(String time) {
    return 'Från $time';
  }

  @override
  String adminToTime(String time) {
    return 'Till $time';
  }

  @override
  String get adminSlotLength => 'Tidslängd';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Totalt: $count tider',
      one: 'Totalt: 1 tid',
      zero: 'Inga tider',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Den första tiden måste vara efter att registreringen stängt.';

  @override
  String adminMaxSlots(int max) {
    return 'Högst $max tider per fönster.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count till';
  }

  @override
  String get adminRegistrationOpened => 'Registreringen öppnad';

  @override
  String get adminOpenAndPublish =>
      'Öppna registreringen och publicera det hemliga talets fingeravtryck';

  @override
  String get plansNameFree => 'Gratis';

  @override
  String get plansNameFair => 'Rättvis';

  @override
  String get plansNameSeniority => 'Väntetid';

  @override
  String get plansTitle => 'Planer och priser';

  @override
  String get plansHero =>
      'Organisationen betalar för planen. Kunderna registrerar sig alltid gratis.';

  @override
  String plansCurrentIs(String plan) {
    return 'Nuvarande plan: $plan';
  }

  @override
  String get plansCurrent => 'Nuvarande plan';

  @override
  String get plansUpgrade => 'Uppgradera';

  @override
  String get plansChoose => 'Välj';

  @override
  String plansUpgraded(String plan) {
    return 'Din organisation har nu planen $plan';
  }

  @override
  String get plansFreePrice => 'Gratis';

  @override
  String plansPerMonth(String price) {
    return '$price / månad';
  }

  @override
  String get plansSuitsFree =>
      'För platser där efterfrågan sällan överstiger tiderna: först till kvarn.';

  @override
  String get plansSuitsFair =>
      'För välbesökta platser där folk tävlar om tiderna: en rättvis, kontrollerbar lottning stoppar rusningen och botarna.';

  @override
  String get plansSuitsSeniority =>
      'För knappa tider där vissa alltid förlorar: de som väntat längst får en garanterad tur.';

  @override
  String get plansFeatFifo => 'Först till kvarn';

  @override
  String get plansFeatOneEntry => 'En anmälan per ID';

  @override
  String get plansFeatSlotOwner =>
      'Tiden är knuten till sin ägare och kontrolleras vid disken';

  @override
  String get plansFeatReassign => 'Avbokade tider fördelas om automatiskt';

  @override
  String get plansFeatLottery => 'Lottning: ingen rusning i öppningssekunden';

  @override
  String get plansFeatWeighted =>
      'Viktad lottning (prioriterade grupper får fler chanser)';

  @override
  String get plansFeatVerifiable =>
      'Kontrollerbar dragning som vem som helst kan granska';

  @override
  String get plansFeatNoSprint =>
      'Ingen spurt i sekunden registreringen öppnar';

  @override
  String get plansFeatBots => 'Botar får bara en anmälan, som alla andra';

  @override
  String get plansFeatSeniority =>
      'Lottning med väntetid: efter N förluster i rad en garanterad tid';

  @override
  String get plansFeatNoShow => 'Uteblivna blockeras i 14 dagar';

  @override
  String get plansCompareTitle => 'Rättvis jämförelse';

  @override
  String get plansRowPrice => 'Gratis registrering för kunder';

  @override
  String get plansRowOneEntry => 'En anmälan per person';

  @override
  String get plansRowNoRace => 'Ingen rusning första sekunden';

  @override
  String get plansRowBots => 'Botar har ingen fördel';

  @override
  String get plansRowVerifiable => 'Resultatet kan kontrolleras';

  @override
  String get plansRowPriority => 'Belönar dem som väntat';

  @override
  String get plansRowLosers => 'Garanterad tid efter upprepade förluster';

  @override
  String get plansRowNoShow => 'Påföljd för uteblivna';

  @override
  String get plansCompareLegend =>
      '✓ ingår · ◐ delvis (viktad lottning ger fler chanser, ingen garanti) · ✗ ingår inte';

  @override
  String get plansNote =>
      'Kunderna registrerar sig alltid gratis. Prenumerationer förnyas varje månad via Google Play och kan sägas upp när som helst.';

  @override
  String get plansTestMode => 'Testläge: ingen riktig betalning';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Din plan avgör vilka fördelningssätt dina tjänster kan använda.';

  @override
  String get adminPlansButton => 'Planer och priser';

  @override
  String adminNeedsPlan(String plan) {
    return 'kräver $plan';
  }

  @override
  String get adminSeniorTitle => 'Väntetid';

  @override
  String get adminSeniorAfter => 'Förluster före garanterad tid';

  @override
  String get adminSeniorAfterHelp =>
      'Den som förlorat så många dragningar i rad får en tid först (2–10).';

  @override
  String get adminSeniorShare => 'Max % garanterade tider';

  @override
  String get adminSeniorShareHelp => 'Resten lottas som vanligt (10–100).';

  @override
  String get adminSeniorDays => 'Dagar innan förluster upphör att gälla';

  @override
  String get adminSeniorDaysHelp =>
      'Äldre förluster räknas inte längre (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Den som missar sin tid blockeras i 14 dagar; personalen markerar uteblivna vid disken.';

  @override
  String get adminSeniorNeedsId =>
      'Krävs för väntetid, så att förlusterna följer personen.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Ange ett heltal från $min till $max';
  }

  @override
  String get aboutPlansTitle => 'Planer';

  @override
  String get aboutPlansBody =>
      'Organisationer väljer en plan; kunderna registrerar sig alltid gratis.';

  @override
  String get aboutPlanFree => 'först till kvarn.';

  @override
  String get aboutPlanFair =>
      'per månad: lottning, viktad lottning, kontrollerbar dragning, ingen rusning, botar får en anmälan.';

  @override
  String get aboutPlanSeniority =>
      'per månad: allt i Rättvis plus en garanterad tid efter upprepade förluster och blockering av uteblivna.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Väntetid: den som har förlorat $after dragningar i rad får en garanterad tid den här gången. Upp till $share% av tiderna går till dem som väntat längst, resten lottas.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Du har väntat $n omgångar.',
      one: 'Du har väntat 1 omgång.',
      zero: 'Du har inte förlorat någon dragning än.',
    );
    return '$_temp0 Efter $after förluster i rad är din tid garanterad.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n av $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Du kvalificerar dig för en garanterad tid den här omgången (upp till $share% av tiderna går till dem som väntat längst).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Väntetid · väntat $n omgångar',
      one: 'Väntetid · väntat 1 omgång',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Rader märkta Väntetid rangordnas först (flest förluster först), sedan alla andra efter lottningspoäng. Kontrollen räknar om även detta.';

  @override
  String get counterMarkNoShow => 'Markera som utebliven';

  @override
  String get counterNoShowTitle => 'Markera som utebliven?';

  @override
  String get counterNoShowBody =>
      'Använd bara detta om personen inte kom. I väntetidsläget blockeras personen från tjänsten i 14 dagar.';

  @override
  String get counterNoShowDone => 'Markerad som utebliven';

  @override
  String get counterNoShowFailed => 'Ingen matchande bokning att markera';
}
