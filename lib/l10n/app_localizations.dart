import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('sw'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Fair Queue'**
  String get appName;

  /// No description provided for @notConfigured.
  ///
  /// In en, this message translates to:
  /// **'This build has no server address.\nRebuild with SUPABASE_URL and SUPABASE_ANON_KEY.'**
  String get notConfigured;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get systemLanguage;

  /// No description provided for @modeLottery.
  ///
  /// In en, this message translates to:
  /// **'Lottery'**
  String get modeLottery;

  /// No description provided for @modeWeighted.
  ///
  /// In en, this message translates to:
  /// **'Weighted lottery'**
  String get modeWeighted;

  /// No description provided for @modeFifo.
  ///
  /// In en, this message translates to:
  /// **'First come, first served'**
  String get modeFifo;

  /// No description provided for @modeLotteryHelp.
  ///
  /// In en, this message translates to:
  /// **'Everyone registers during a period, then a lottery anyone can verify. Registration time does not matter.'**
  String get modeLotteryHelp;

  /// No description provided for @modeWeightedHelp.
  ///
  /// In en, this message translates to:
  /// **'Like the lottery, but people who lost in earlier windows get a bigger chance (up to 5 times).'**
  String get modeWeightedHelp;

  /// No description provided for @modeFifoHelp.
  ///
  /// In en, this message translates to:
  /// **'Whoever registers first gets the first slot. Suitable when there are enough slots for everyone.'**
  String get modeFifoHelp;

  /// No description provided for @errNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission for this action.'**
  String get errNotAllowed;

  /// No description provided for @errWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'The registration window is closed.'**
  String get errWindowClosed;

  /// No description provided for @errWindowOpen.
  ///
  /// In en, this message translates to:
  /// **'This service already has an open window. Run its draw first.'**
  String get errWindowOpen;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No user with this email. They must sign in to the app once first.'**
  String get errUserNotFound;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid data. Check the fields.'**
  String get errInvalidInput;

  /// No description provided for @errSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in first.'**
  String get errSignIn;

  /// No description provided for @errSlugTaken.
  ///
  /// In en, this message translates to:
  /// **'This organization code is taken. Choose another.'**
  String get errSlugTaken;

  /// No description provided for @errSlugFormat.
  ///
  /// In en, this message translates to:
  /// **'Code: lowercase English letters, digits and hyphens, 3 to 30 characters.'**
  String get errSlugFormat;

  /// No description provided for @errLogin.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get errLogin;

  /// No description provided for @errOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get errOffline;

  /// No description provided for @errGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {details}'**
  String errGeneric(String details);

  /// No description provided for @modeSeniority.
  ///
  /// In en, this message translates to:
  /// **'Lottery with waiting seniority'**
  String get modeSeniority;

  /// No description provided for @modeSeniorityHelp.
  ///
  /// In en, this message translates to:
  /// **'A lottery, but whoever has lost several times in a row gets a guaranteed slot next time. Nobody waits forever.'**
  String get modeSeniorityHelp;

  /// No description provided for @errPlanRequired.
  ///
  /// In en, this message translates to:
  /// **'This allocation mode is not in your organization\'s plan. Upgrade the plan first.'**
  String get errPlanRequired;

  /// No description provided for @errNoShowPenalty.
  ///
  /// In en, this message translates to:
  /// **'You missed your last appointment, so you cannot register for this service for a few days.'**
  String get errNoShowPenalty;

  /// No description provided for @errIdRequired.
  ///
  /// In en, this message translates to:
  /// **'The seniority mode needs an ID field (e.g. national ID) so each person is counted once.'**
  String get errIdRequired;

  /// No description provided for @errPlanLimit.
  ///
  /// In en, this message translates to:
  /// **'You have reached your plan\'s limit. Upgrade the plan to add more.'**
  String get errPlanLimit;

  /// No description provided for @plansNameBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get plansNameBusiness;

  /// No description provided for @plansSuitsBusiness.
  ///
  /// In en, this message translates to:
  /// **'For large centers that serve thousands of customers every month.'**
  String get plansSuitsBusiness;

  /// No description provided for @plansMonthly.
  ///
  /// In en, this message translates to:
  /// **'Up to {n} registrations a month'**
  String plansMonthly(String n);

  /// No description provided for @plansMonthlyUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited registrations'**
  String get plansMonthlyUnlimited;

  /// No description provided for @plansVolumeNote.
  ///
  /// In en, this message translates to:
  /// **'The price follows your size: when your customers outgrow your plan, you move to the next one. Customers are never turned away.'**
  String get plansVolumeNote;

  /// No description provided for @usageOf.
  ///
  /// In en, this message translates to:
  /// **'This month: {used} of {limit} registrations'**
  String usageOf(String used, String limit);

  /// No description provided for @usageUnlimited.
  ///
  /// In en, this message translates to:
  /// **'This month: {used} registrations'**
  String usageUnlimited(String used);

  /// No description provided for @usageNear.
  ///
  /// In en, this message translates to:
  /// **'You have used most of your plan this month. Upgrade to keep opening windows.'**
  String get usageNear;

  /// No description provided for @usageGrace.
  ///
  /// In en, this message translates to:
  /// **'You passed your plan\'s limit. Customers can still register, and you can open new windows until {date}. After that, upgrade.'**
  String usageGrace(String date);

  /// No description provided for @usageBlocked.
  ///
  /// In en, this message translates to:
  /// **'You passed your plan\'s limit. Upgrade to open new windows. Open windows and bookings are not affected.'**
  String get usageBlocked;

  /// No description provided for @errStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play isn\'t available on this device. Install or update Google Play, then try again.'**
  String get errStoreUnavailable;

  /// No description provided for @homeNavEntries.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get homeNavEntries;

  /// No description provided for @homeNavOrgs.
  ///
  /// In en, this message translates to:
  /// **'My orgs'**
  String get homeNavOrgs;

  /// No description provided for @homeNavAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get homeNavAbout;

  /// No description provided for @aboutDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get aboutDeleteAccount;

  /// No description provided for @aboutDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get aboutDeleteTitle;

  /// No description provided for @aboutDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and your registrations, and any organization where you are the only admin. This cannot be undone.'**
  String get aboutDeleteBody;

  /// No description provided for @authTagline.
  ///
  /// In en, this message translates to:
  /// **'Appointments without the race or the brokers, for any organization that books customers.'**
  String get authTagline;

  /// No description provided for @authConfirmSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a confirmation link to your email. Open it on this phone and the app will sign you in.'**
  String get authConfirmSent;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get authEmailInvalid;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String authPasswordShort(int count);

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authSignUp;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I have an account: sign in'**
  String get authHaveAccount;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account yet: create one'**
  String get authNoAccount;

  /// No description provided for @homeTabExplore.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get homeTabExplore;

  /// No description provided for @homeTabEntries.
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get homeTabEntries;

  /// No description provided for @homeTabOrgs.
  ///
  /// In en, this message translates to:
  /// **'My orgs'**
  String get homeTabOrgs;

  /// No description provided for @homeTabAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get homeTabAbout;

  /// No description provided for @homeExploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Find an organization'**
  String get homeExploreTitle;

  /// No description provided for @homeExploreHero.
  ///
  /// In en, this message translates to:
  /// **'Hello! Enter an organization\'s code to see its services and register.'**
  String get homeExploreHero;

  /// No description provided for @homeEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the organization code'**
  String get homeEnterCode;

  /// No description provided for @homeEnterCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'The organization gives you a code like clinic-sami, or a QR code to scan.'**
  String get homeEnterCodeHelp;

  /// No description provided for @homeOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get homeOpen;

  /// No description provided for @homeExploreNote.
  ///
  /// In en, this message translates to:
  /// **'A general app for any organization, most useful when demand exceeds available slots. Details in \"About\".'**
  String get homeExploreNote;

  /// No description provided for @homeEntriesHero.
  ///
  /// In en, this message translates to:
  /// **'Every appointment you registered for, and its result.'**
  String get homeEntriesHero;

  /// No description provided for @homeEntriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t registered for any appointment yet.'**
  String get homeEntriesEmpty;

  /// No description provided for @homeStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get homeStatusCancelled;

  /// No description provided for @homeStatusRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered · draw {time}'**
  String homeStatusRegistered(String time);

  /// No description provided for @homeStatusSlot.
  ///
  /// In en, this message translates to:
  /// **'Your appointment: {time}'**
  String homeStatusSlot(String time);

  /// No description provided for @homeStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting list · your rank {rank}'**
  String homeStatusWaiting(String rank);

  /// No description provided for @homeOrgsHero.
  ///
  /// In en, this message translates to:
  /// **'Organizations you manage or work at.'**
  String get homeOrgsHero;

  /// No description provided for @homeRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get homeRoleAdmin;

  /// No description provided for @homeRoleStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get homeRoleStaff;

  /// No description provided for @homeOrgsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You don\'t manage any organization. If you book appointments for customers, create yours.'**
  String get homeOrgsEmpty;

  /// No description provided for @homeCreateOrg.
  ///
  /// In en, this message translates to:
  /// **'Create a new organization'**
  String get homeCreateOrg;

  /// No description provided for @aboutHero.
  ///
  /// In en, this message translates to:
  /// **'Fair appointments: no race, no bots, no brokers.'**
  String get aboutHero;

  /// No description provided for @aboutWhoTitle.
  ///
  /// In en, this message translates to:
  /// **'Who is this app for?'**
  String get aboutWhoTitle;

  /// No description provided for @aboutWhoBody.
  ///
  /// In en, this message translates to:
  /// **'Any organization that books appointments for customers: a clinic, university, training center, shop, service office or government agency.'**
  String get aboutWhoBody;

  /// No description provided for @aboutWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where does it help most?'**
  String get aboutWhereTitle;

  /// No description provided for @aboutWhereBody.
  ///
  /// In en, this message translates to:
  /// **'When demand exceeds available slots, people race in the first second, bots grab slots and brokers resell them:'**
  String get aboutWhereBody;

  /// No description provided for @aboutWhereList.
  ///
  /// In en, this message translates to:
  /// **'• A doctor booked out for months\n• Course registration with limited seats\n• A limited product release\n• A crowded public service'**
  String get aboutWhereList;

  /// No description provided for @aboutWhenNotTitle.
  ///
  /// In en, this message translates to:
  /// **'When don\'t you need it?'**
  String get aboutWhenNotTitle;

  /// No description provided for @aboutWhenNotBody.
  ///
  /// In en, this message translates to:
  /// **'If your slots are enough for everyone, any normal booking app will do. You can also choose \"first come, first served\" here and it works like normal booking.'**
  String get aboutWhenNotBody;

  /// No description provided for @aboutHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How does it work?'**
  String get aboutHowTitle;

  /// No description provided for @aboutHowBody.
  ///
  /// In en, this message translates to:
  /// **'1. The organization opens a registration window and publishes a fingerprint of a secret number before registration starts.\n2. Everyone registers once, any time during the window. Speed doesn\'t help.\n3. After closing, the draw runs and the secret is revealed, so anyone can redo the calculation on their phone and get the same result.\n4. An appointment belongs to its owner and can\'t be transferred. If cancelled, it goes automatically to the next in line.'**
  String get aboutHowBody;

  /// No description provided for @aboutFairTitle.
  ///
  /// In en, this message translates to:
  /// **'Why not first come, first served? Is the lottery fair?'**
  String get aboutFairTitle;

  /// No description provided for @aboutFairBody.
  ///
  /// In en, this message translates to:
  /// **'• When slots are fewer than applicants, first-come rewards bots, faster internet and brokers who grab every slot in the first second and resell them.\n• In the lottery, everyone who registers before the deadline has exactly the same chance. Registering early gains nothing and registering later loses nothing; the deadline is public.\n• In weighted mode, those who lost before get extra chances, up to 5x.\n• Anyone can verify the draw themselves.\n• If there are enough slots for everyone, the organization can choose \"first come, first served\".'**
  String get aboutFairBody;

  /// No description provided for @aboutSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get aboutSignOut;

  /// No description provided for @orgTitle.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get orgTitle;

  /// No description provided for @orgNotFound.
  ///
  /// In en, this message translates to:
  /// **'No organization with this code.'**
  String get orgNotFound;

  /// No description provided for @orgYouAdmin.
  ///
  /// In en, this message translates to:
  /// **'You manage this organization'**
  String get orgYouAdmin;

  /// No description provided for @orgYouStaff.
  ///
  /// In en, this message translates to:
  /// **'You work at this organization'**
  String get orgYouStaff;

  /// No description provided for @orgManage.
  ///
  /// In en, this message translates to:
  /// **'Manage organization and services'**
  String get orgManage;

  /// No description provided for @orgNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet.'**
  String get orgNoServices;

  /// No description provided for @orgNoWindow.
  ///
  /// In en, this message translates to:
  /// **'No registration window right now'**
  String get orgNoWindow;

  /// No description provided for @orgDrawn.
  ///
  /// In en, this message translates to:
  /// **'Draw done · {slots} slots'**
  String orgDrawn(String slots);

  /// No description provided for @orgOpenUntil.
  ///
  /// In en, this message translates to:
  /// **'Registration open until {time} · {slots} slots · {count} registered'**
  String orgOpenUntil(String time, String slots, String count);

  /// No description provided for @orgClosed.
  ///
  /// In en, this message translates to:
  /// **'Registration ended · awaiting the draw'**
  String get orgClosed;

  /// No description provided for @orgOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get orgOpen;

  /// No description provided for @orgClosedChip.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get orgClosedChip;

  /// No description provided for @winTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get winTitle;

  /// No description provided for @winDrawn.
  ///
  /// In en, this message translates to:
  /// **'Draw done'**
  String get winDrawn;

  /// No description provided for @winOpen.
  ///
  /// In en, this message translates to:
  /// **'Registration open'**
  String get winOpen;

  /// No description provided for @winClosed.
  ///
  /// In en, this message translates to:
  /// **'Registration closed'**
  String get winClosed;

  /// No description provided for @winClosesAt.
  ///
  /// In en, this message translates to:
  /// **'Registration closes: {time}'**
  String winClosesAt(String time);

  /// No description provided for @winClosedAt.
  ///
  /// In en, this message translates to:
  /// **'Registration closed: {time}'**
  String winClosedAt(String time);

  /// No description provided for @winCommitLabel.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint of the secret number, published before registration'**
  String get winCommitLabel;

  /// No description provided for @winCloseAndAssign.
  ///
  /// In en, this message translates to:
  /// **'Close registration and assign slots'**
  String get winCloseAndAssign;

  /// No description provided for @winCloseAndDraw.
  ///
  /// In en, this message translates to:
  /// **'Close registration and run the draw'**
  String get winCloseAndDraw;

  /// No description provided for @winDrawConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Run the draw?'**
  String get winDrawConfirmTitle;

  /// No description provided for @winDrawConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Registration will close immediately. This cannot be undone.'**
  String get winDrawConfirmBody;

  /// No description provided for @winDrawDone.
  ///
  /// In en, this message translates to:
  /// **'Draw complete'**
  String get winDrawDone;

  /// No description provided for @winCounterCheck.
  ///
  /// In en, this message translates to:
  /// **'Counter check'**
  String get winCounterCheck;

  /// No description provided for @winAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This account or {idLabel} is already registered. One registration per person.'**
  String winAlreadyRegistered(String idLabel);

  /// No description provided for @winIdentifier.
  ///
  /// In en, this message translates to:
  /// **'identifier'**
  String get winIdentifier;

  /// No description provided for @winClosedNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registration is closed. You didn\'t register for this window.'**
  String get winClosedNotRegistered;

  /// No description provided for @winRegisterOnce.
  ///
  /// In en, this message translates to:
  /// **'Register once'**
  String get winRegisterOnce;

  /// No description provided for @winNoRush.
  ///
  /// In en, this message translates to:
  /// **'No need to hurry: the first to register equals the last.'**
  String get winNoRush;

  /// No description provided for @winFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get winFullName;

  /// No description provided for @winEnterName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get winEnterName;

  /// No description provided for @winIdentHelper.
  ///
  /// In en, this message translates to:
  /// **'Stored as an encrypted fingerprint, not as a number. You\'ll be asked for it at the counter.'**
  String get winIdentHelper;

  /// No description provided for @winEnterIdent.
  ///
  /// In en, this message translates to:
  /// **'Enter {idLabel}'**
  String winEnterIdent(String idLabel);

  /// No description provided for @winRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get winRegister;

  /// No description provided for @winYouCancelled.
  ///
  /// In en, this message translates to:
  /// **'You cancelled your registration in this window.'**
  String get winYouCancelled;

  /// No description provided for @winCancelConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel registration?'**
  String get winCancelConfirmTitle;

  /// No description provided for @winCancelLoseSlot.
  ///
  /// In en, this message translates to:
  /// **'Your slot will go to the next in line and can\'t be recovered.'**
  String get winCancelLoseSlot;

  /// No description provided for @winCancelNoDraw.
  ///
  /// In en, this message translates to:
  /// **'You won\'t enter the draw.'**
  String get winCancelNoDraw;

  /// No description provided for @winCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get winCancelled;

  /// No description provided for @winCancelMine.
  ///
  /// In en, this message translates to:
  /// **'Cancel my registration'**
  String get winCancelMine;

  /// No description provided for @winYouAreRegistered.
  ///
  /// In en, this message translates to:
  /// **'You\'re registered'**
  String get winYouAreRegistered;

  /// No description provided for @winDrawAfter.
  ///
  /// In en, this message translates to:
  /// **'The draw runs after {time}. Come back then to see your result.'**
  String winDrawAfter(String time);

  /// No description provided for @winYourChances.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{You have 1 chance} other{You have {count} chances because you didn\'t win in earlier windows.}}'**
  String winYourChances(int count);

  /// No description provided for @winWaitlist.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the waiting list'**
  String get winWaitlist;

  /// No description provided for @winWaitlistRank.
  ///
  /// In en, this message translates to:
  /// **'Your position is {rank}. If someone ahead of you cancels, their slot moves to you automatically.'**
  String winWaitlistRank(int rank);

  /// No description provided for @winYouGotSlot.
  ///
  /// In en, this message translates to:
  /// **'You have an appointment'**
  String get winYouGotSlot;

  /// No description provided for @winShowCode.
  ///
  /// In en, this message translates to:
  /// **'Show this code at the counter. It can\'t be transferred to anyone else.'**
  String get winShowCode;

  /// No description provided for @winShowCodeWithId.
  ///
  /// In en, this message translates to:
  /// **'Show this code with your {idLabel} at the counter. It can\'t be transferred to anyone else.'**
  String winShowCodeWithId(String idLabel);

  /// No description provided for @winStatAttempts.
  ///
  /// In en, this message translates to:
  /// **'Requests sent'**
  String get winStatAttempts;

  /// No description provided for @winStatRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get winStatRegistered;

  /// No description provided for @winStatRejected.
  ///
  /// In en, this message translates to:
  /// **'Duplicates rejected'**
  String get winStatRejected;

  /// No description provided for @winStatSlots.
  ///
  /// In en, this message translates to:
  /// **'Available slots'**
  String get winStatSlots;

  /// No description provided for @winBoardTitle.
  ///
  /// In en, this message translates to:
  /// **'Public result'**
  String get winBoardTitle;

  /// No description provided for @winBoardHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press a name to cancel their appointment (e.g. no-show).'**
  String get winBoardHint;

  /// No description provided for @winBoardEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody registered.'**
  String get winBoardEmpty;

  /// No description provided for @winStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get winStatusCancelled;

  /// No description provided for @winStatusWaitlist.
  ///
  /// In en, this message translates to:
  /// **'Waiting list'**
  String get winStatusWaitlist;

  /// No description provided for @winChances.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 chance} other{{count} chances}}'**
  String winChances(int count);

  /// No description provided for @winYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get winYou;

  /// No description provided for @winCancelEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel {name}\'s appointment?'**
  String winCancelEntryTitle(String name);

  /// No description provided for @winCancelEntryBody.
  ///
  /// In en, this message translates to:
  /// **'It will go to the next in line.'**
  String get winCancelEntryBody;

  /// No description provided for @winVerifyBadCommit.
  ///
  /// In en, this message translates to:
  /// **'The secret number doesn\'t match the fingerprint published before registration.'**
  String get winVerifyBadCommit;

  /// No description provided for @winVerifyOk.
  ///
  /// In en, this message translates to:
  /// **'The secret number matches the fingerprint, and the order computed on your phone matches the published one exactly.'**
  String get winVerifyOk;

  /// No description provided for @winVerifyBadOrder.
  ///
  /// In en, this message translates to:
  /// **'The secret number is correct, but the published order doesn\'t match the computation!'**
  String get winVerifyBadOrder;

  /// No description provided for @winVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust no one: verify it yourself'**
  String get winVerifyTitle;

  /// No description provided for @winVerifyBody.
  ///
  /// In en, this message translates to:
  /// **'This is the secret number revealed after the draw. Your phone computes the order from it without asking the server.'**
  String get winVerifyBody;

  /// No description provided for @winVerifyButton.
  ///
  /// In en, this message translates to:
  /// **'Recompute on my phone'**
  String get winVerifyButton;

  /// No description provided for @counterTitle.
  ///
  /// In en, this message translates to:
  /// **'Counter check'**
  String get counterTitle;

  /// No description provided for @counterCode.
  ///
  /// In en, this message translates to:
  /// **'Appointment code'**
  String get counterCode;

  /// No description provided for @counterShownIdent.
  ///
  /// In en, this message translates to:
  /// **'{idLabel} shown'**
  String counterShownIdent(String idLabel);

  /// No description provided for @counterCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get counterCheck;

  /// No description provided for @counterValid.
  ///
  /// In en, this message translates to:
  /// **'Valid appointment'**
  String get counterValid;

  /// No description provided for @counterNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match: the code is wrong, cancelled, or doesn\'t belong to this person.'**
  String get counterNoMatch;

  /// No description provided for @adminNewOrg.
  ///
  /// In en, this message translates to:
  /// **'New organization'**
  String get adminNewOrg;

  /// No description provided for @adminNewOrgIntro.
  ///
  /// In en, this message translates to:
  /// **'The app works for any organization that schedules appointments. It helps most when demand for your slots exceeds what you can serve: the lottery ends the race, bot booking and slot reselling.'**
  String get adminNewOrgIntro;

  /// No description provided for @adminOrgDetails.
  ///
  /// In en, this message translates to:
  /// **'Organization details'**
  String get adminOrgDetails;

  /// No description provided for @adminOrgName.
  ///
  /// In en, this message translates to:
  /// **'Organization name'**
  String get adminOrgName;

  /// No description provided for @adminOrgNameHint.
  ///
  /// In en, this message translates to:
  /// **'Dr. Sami\'s Clinic'**
  String get adminOrgNameHint;

  /// No description provided for @adminEnterName.
  ///
  /// In en, this message translates to:
  /// **'Enter the name'**
  String get adminEnterName;

  /// No description provided for @adminShareCode.
  ///
  /// In en, this message translates to:
  /// **'Share code'**
  String get adminShareCode;

  /// No description provided for @adminShareCodeHelper.
  ///
  /// In en, this message translates to:
  /// **'Customers type this code'**
  String get adminShareCodeHelper;

  /// No description provided for @adminSlugInvalid.
  ///
  /// In en, this message translates to:
  /// **'Lowercase English letters, digits and hyphens (3–30)'**
  String get adminSlugInvalid;

  /// No description provided for @adminShortDescOptional.
  ///
  /// In en, this message translates to:
  /// **'Short description (optional)'**
  String get adminShortDescOptional;

  /// No description provided for @adminCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get adminCreate;

  /// No description provided for @adminShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your organization with customers'**
  String get adminShareTitle;

  /// No description provided for @adminShareHint.
  ///
  /// In en, this message translates to:
  /// **'Customers type this code in \"Find an organization\".'**
  String get adminShareHint;

  /// No description provided for @adminServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get adminServices;

  /// No description provided for @adminNoServices.
  ///
  /// In en, this message translates to:
  /// **'No services yet'**
  String get adminNoServices;

  /// No description provided for @adminEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get adminEdit;

  /// No description provided for @adminOpenWindowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open a registration window'**
  String get adminOpenWindowTooltip;

  /// No description provided for @adminAddService.
  ///
  /// In en, this message translates to:
  /// **'Add service'**
  String get adminAddService;

  /// No description provided for @adminTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get adminTeam;

  /// No description provided for @adminTeamHelp.
  ///
  /// In en, this message translates to:
  /// **'Staff check appointments at the counter and cancel no-shows. Admins manage everything. The person must sign in to the app once before being added.'**
  String get adminTeamHelp;

  /// No description provided for @adminEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get adminEmail;

  /// No description provided for @adminRoleStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get adminRoleStaff;

  /// No description provided for @adminRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminRoleAdmin;

  /// No description provided for @adminRoleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get adminRoleCustomer;

  /// No description provided for @adminAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get adminAdded;

  /// No description provided for @adminAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get adminAdd;

  /// No description provided for @adminNewService.
  ///
  /// In en, this message translates to:
  /// **'New service'**
  String get adminNewService;

  /// No description provided for @adminEditService.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get adminEditService;

  /// No description provided for @adminServiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Service details'**
  String get adminServiceDetails;

  /// No description provided for @adminServiceName.
  ///
  /// In en, this message translates to:
  /// **'Service name'**
  String get adminServiceName;

  /// No description provided for @adminServiceNameHint.
  ///
  /// In en, this message translates to:
  /// **'First visit'**
  String get adminServiceNameHint;

  /// No description provided for @adminBranchOptional.
  ///
  /// In en, this message translates to:
  /// **'Branch or location (optional)'**
  String get adminBranchOptional;

  /// No description provided for @adminDescOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get adminDescOptional;

  /// No description provided for @adminAllocationMode.
  ///
  /// In en, this message translates to:
  /// **'How slots are allocated'**
  String get adminAllocationMode;

  /// No description provided for @adminPreventDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Prevent duplicate registration'**
  String get adminPreventDuplicates;

  /// No description provided for @adminPreventDuplicatesHelp.
  ///
  /// In en, this message translates to:
  /// **'Always: one registration per account. You can also require a number that is checked at the counter, so one person cannot register with several accounts.'**
  String get adminPreventDuplicatesHelp;

  /// No description provided for @adminRequireId.
  ///
  /// In en, this message translates to:
  /// **'Ask the customer for an ID number'**
  String get adminRequireId;

  /// No description provided for @adminFieldName.
  ///
  /// In en, this message translates to:
  /// **'Field name'**
  String get adminFieldName;

  /// No description provided for @adminFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'ID number, file number, student number…'**
  String get adminFieldNameHint;

  /// No description provided for @adminEnterFieldName.
  ///
  /// In en, this message translates to:
  /// **'Enter the field name'**
  String get adminEnterFieldName;

  /// No description provided for @adminSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get adminSave;

  /// No description provided for @adminSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get adminSaved;

  /// No description provided for @adminWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'Window: {name}'**
  String adminWindowTitle(String name);

  /// No description provided for @adminWhenCloses.
  ///
  /// In en, this message translates to:
  /// **'When does registration close?'**
  String get adminWhenCloses;

  /// No description provided for @adminFifoCloseHint.
  ///
  /// In en, this message translates to:
  /// **'You can also hand out slots earlier from the window page.'**
  String get adminFifoCloseHint;

  /// No description provided for @adminLotteryCloseHint.
  ///
  /// In en, this message translates to:
  /// **'Then press \"Run the lottery\" on the window page. You can also run it early.'**
  String get adminLotteryCloseHint;

  /// No description provided for @adminSlotsToHandOut.
  ///
  /// In en, this message translates to:
  /// **'Slots to hand out'**
  String get adminSlotsToHandOut;

  /// No description provided for @adminFromDay.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String adminFromDay(String date);

  /// No description provided for @adminDaysCount.
  ///
  /// In en, this message translates to:
  /// **'Number of days'**
  String get adminDaysCount;

  /// No description provided for @adminFromTime.
  ///
  /// In en, this message translates to:
  /// **'From {time}'**
  String adminFromTime(String time);

  /// No description provided for @adminToTime.
  ///
  /// In en, this message translates to:
  /// **'To {time}'**
  String adminToTime(String time);

  /// No description provided for @adminSlotLength.
  ///
  /// In en, this message translates to:
  /// **'Slot length'**
  String get adminSlotLength;

  /// No description provided for @adminMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String adminMinutes(int count);

  /// No description provided for @adminTotalSlots.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No slots} =1{Total: 1 slot} other{Total: {count} slots}}'**
  String adminTotalSlots(int count);

  /// No description provided for @adminFirstSlotAfterClose.
  ///
  /// In en, this message translates to:
  /// **'The first slot must be after registration closes.'**
  String get adminFirstSlotAfterClose;

  /// No description provided for @adminMaxSlots.
  ///
  /// In en, this message translates to:
  /// **'At most {max} slots per window.'**
  String adminMaxSlots(int max);

  /// No description provided for @adminMoreSlots.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String adminMoreSlots(int count);

  /// No description provided for @adminRegistrationOpened.
  ///
  /// In en, this message translates to:
  /// **'Registration opened'**
  String get adminRegistrationOpened;

  /// No description provided for @adminOpenAndPublish.
  ///
  /// In en, this message translates to:
  /// **'Open registration and publish the secret\'s fingerprint'**
  String get adminOpenAndPublish;

  /// No description provided for @plansNameFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get plansNameFree;

  /// No description provided for @plansNameFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get plansNameFair;

  /// No description provided for @plansNameSeniority.
  ///
  /// In en, this message translates to:
  /// **'Seniority'**
  String get plansNameSeniority;

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans & prices'**
  String get plansTitle;

  /// No description provided for @plansHero.
  ///
  /// In en, this message translates to:
  /// **'The organization pays for the plan. Customers always register for free.'**
  String get plansHero;

  /// No description provided for @plansCurrentIs.
  ///
  /// In en, this message translates to:
  /// **'Current plan: {plan}'**
  String plansCurrentIs(String plan);

  /// No description provided for @plansCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get plansCurrent;

  /// No description provided for @plansUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get plansUpgrade;

  /// No description provided for @plansChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get plansChoose;

  /// No description provided for @plansUpgraded.
  ///
  /// In en, this message translates to:
  /// **'Your organization is now on the {plan} plan'**
  String plansUpgraded(String plan);

  /// No description provided for @plansFreePrice.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get plansFreePrice;

  /// No description provided for @plansPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / month'**
  String plansPerMonth(String price);

  /// No description provided for @plansSuitsFree.
  ///
  /// In en, this message translates to:
  /// **'For places where demand rarely exceeds the slots: first come, first served.'**
  String get plansSuitsFree;

  /// No description provided for @plansSuitsFair.
  ///
  /// In en, this message translates to:
  /// **'For busy places where people race for slots: a fair, checkable lottery ends the race and the bots.'**
  String get plansSuitsFair;

  /// No description provided for @plansSuitsSeniority.
  ///
  /// In en, this message translates to:
  /// **'For scarce slots where some people keep losing: those who waited longest get a guaranteed turn.'**
  String get plansSuitsSeniority;

  /// No description provided for @plansFeatFifo.
  ///
  /// In en, this message translates to:
  /// **'First come, first served'**
  String get plansFeatFifo;

  /// No description provided for @plansFeatOneEntry.
  ///
  /// In en, this message translates to:
  /// **'One entry per ID'**
  String get plansFeatOneEntry;

  /// No description provided for @plansFeatSlotOwner.
  ///
  /// In en, this message translates to:
  /// **'Slot bound to its owner, checked at the counter'**
  String get plansFeatSlotOwner;

  /// No description provided for @plansFeatReassign.
  ///
  /// In en, this message translates to:
  /// **'Cancelled slots reassigned automatically'**
  String get plansFeatReassign;

  /// No description provided for @plansFeatLottery.
  ///
  /// In en, this message translates to:
  /// **'Lottery: no race at the opening second'**
  String get plansFeatLottery;

  /// No description provided for @plansFeatWeighted.
  ///
  /// In en, this message translates to:
  /// **'Weighted lottery (priority groups get more chances)'**
  String get plansFeatWeighted;

  /// No description provided for @plansFeatVerifiable.
  ///
  /// In en, this message translates to:
  /// **'Verifiable draw anyone can check'**
  String get plansFeatVerifiable;

  /// No description provided for @plansFeatNoSprint.
  ///
  /// In en, this message translates to:
  /// **'No sprint at the second registration opens'**
  String get plansFeatNoSprint;

  /// No description provided for @plansFeatBots.
  ///
  /// In en, this message translates to:
  /// **'Bots get just one entry, like everyone'**
  String get plansFeatBots;

  /// No description provided for @plansFeatSeniority.
  ///
  /// In en, this message translates to:
  /// **'Lottery with waiting seniority: after N losses in a row, a guaranteed slot'**
  String get plansFeatSeniority;

  /// No description provided for @plansFeatNoShow.
  ///
  /// In en, this message translates to:
  /// **'No-shows blocked for 14 days'**
  String get plansFeatNoShow;

  /// No description provided for @plansCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Fair comparison'**
  String get plansCompareTitle;

  /// No description provided for @plansRowPrice.
  ///
  /// In en, this message translates to:
  /// **'Free registration for customers'**
  String get plansRowPrice;

  /// No description provided for @plansRowOneEntry.
  ///
  /// In en, this message translates to:
  /// **'One entry per person'**
  String get plansRowOneEntry;

  /// No description provided for @plansRowNoRace.
  ///
  /// In en, this message translates to:
  /// **'No race for the first second'**
  String get plansRowNoRace;

  /// No description provided for @plansRowBots.
  ///
  /// In en, this message translates to:
  /// **'Bots have no advantage'**
  String get plansRowBots;

  /// No description provided for @plansRowVerifiable.
  ///
  /// In en, this message translates to:
  /// **'Result can be verified'**
  String get plansRowVerifiable;

  /// No description provided for @plansRowPriority.
  ///
  /// In en, this message translates to:
  /// **'Rewards those who waited'**
  String get plansRowPriority;

  /// No description provided for @plansRowLosers.
  ///
  /// In en, this message translates to:
  /// **'Guaranteed slot after repeated losses'**
  String get plansRowLosers;

  /// No description provided for @plansRowNoShow.
  ///
  /// In en, this message translates to:
  /// **'Penalty for no-shows'**
  String get plansRowNoShow;

  /// No description provided for @plansCompareLegend.
  ///
  /// In en, this message translates to:
  /// **'✓ included · ◐ partly (weighted lottery gives more chances, not a guarantee) · ✗ not included'**
  String get plansCompareLegend;

  /// No description provided for @plansNote.
  ///
  /// In en, this message translates to:
  /// **'Customers always register for free. Subscriptions renew monthly via Google Play and can be cancelled anytime.'**
  String get plansNote;

  /// No description provided for @plansTestMode.
  ///
  /// In en, this message translates to:
  /// **'Test mode: no real payment'**
  String get plansTestMode;

  /// No description provided for @adminPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get adminPlanTitle;

  /// No description provided for @adminPlanHelp.
  ///
  /// In en, this message translates to:
  /// **'Your plan decides which allocation modes your services can use.'**
  String get adminPlanHelp;

  /// No description provided for @adminPlansButton.
  ///
  /// In en, this message translates to:
  /// **'Plans & prices'**
  String get adminPlansButton;

  /// No description provided for @adminNeedsPlan.
  ///
  /// In en, this message translates to:
  /// **'needs {plan}'**
  String adminNeedsPlan(String plan);

  /// No description provided for @adminSeniorTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting seniority'**
  String get adminSeniorTitle;

  /// No description provided for @adminSeniorAfter.
  ///
  /// In en, this message translates to:
  /// **'Losses before a guaranteed slot'**
  String get adminSeniorAfter;

  /// No description provided for @adminSeniorAfterHelp.
  ///
  /// In en, this message translates to:
  /// **'Whoever lost this many draws in a row gets a slot first (2–10).'**
  String get adminSeniorAfterHelp;

  /// No description provided for @adminSeniorShare.
  ///
  /// In en, this message translates to:
  /// **'Max % of slots guaranteed'**
  String get adminSeniorShare;

  /// No description provided for @adminSeniorShareHelp.
  ///
  /// In en, this message translates to:
  /// **'The rest are drawn by lottery as usual (10–100).'**
  String get adminSeniorShareHelp;

  /// No description provided for @adminSeniorDays.
  ///
  /// In en, this message translates to:
  /// **'Days before losses expire'**
  String get adminSeniorDays;

  /// No description provided for @adminSeniorDaysHelp.
  ///
  /// In en, this message translates to:
  /// **'Older losses no longer count (7–365).'**
  String get adminSeniorDaysHelp;

  /// No description provided for @adminSeniorNoShow.
  ///
  /// In en, this message translates to:
  /// **'People who miss their slot are blocked for 14 days; staff mark no-shows at the counter.'**
  String get adminSeniorNoShow;

  /// No description provided for @adminSeniorNeedsId.
  ///
  /// In en, this message translates to:
  /// **'Required for seniority, so losses follow the person.'**
  String get adminSeniorNeedsId;

  /// No description provided for @adminNumberRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from {min} to {max}'**
  String adminNumberRange(int min, int max);

  /// No description provided for @aboutPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get aboutPlansTitle;

  /// No description provided for @aboutPlansBody.
  ///
  /// In en, this message translates to:
  /// **'Organizations choose a plan; customers always register for free.'**
  String get aboutPlansBody;

  /// No description provided for @aboutPlanFree.
  ///
  /// In en, this message translates to:
  /// **'first come, first served.'**
  String get aboutPlanFree;

  /// No description provided for @aboutPlanFair.
  ///
  /// In en, this message translates to:
  /// **'per month: lottery, weighted lottery, verifiable draw, no race, bots get one entry.'**
  String get aboutPlanFair;

  /// No description provided for @aboutPlanSeniority.
  ///
  /// In en, this message translates to:
  /// **'per month: everything in Fair plus a guaranteed slot after repeated losses and a block for no-shows.'**
  String get aboutPlanSeniority;

  /// No description provided for @winSeniorityExplain.
  ///
  /// In en, this message translates to:
  /// **'Waiting seniority: anyone who has lost {after} draws in a row gets a guaranteed slot this time. Up to {share}% of the slots go to the longest-waiting, the rest by lottery.'**
  String winSeniorityExplain(int after, int share);

  /// No description provided for @winSeniorityWaited.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{You have not lost a draw yet.} =1{You have waited 1 round.} other{You have waited {n} rounds.}} After {after} losses in a row, your slot is guaranteed.'**
  String winSeniorityWaited(int n, int after);

  /// No description provided for @winSeniorityProgress.
  ///
  /// In en, this message translates to:
  /// **'{n} of {after}'**
  String winSeniorityProgress(int n, int after);

  /// No description provided for @winSeniorityQualify.
  ///
  /// In en, this message translates to:
  /// **'You qualify for a guaranteed slot this round (up to {share}% of slots go to the longest-waiting).'**
  String winSeniorityQualify(int share);

  /// No description provided for @winSeniorityTag.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Seniority · waited 1 round} other{Seniority · waited {n} rounds}}'**
  String winSeniorityTag(int n);

  /// No description provided for @winVerifySeniority.
  ///
  /// In en, this message translates to:
  /// **'Rows marked Seniority are ranked first (most losses first), then everyone else by lottery score. The check recomputes this too.'**
  String get winVerifySeniority;

  /// No description provided for @counterMarkNoShow.
  ///
  /// In en, this message translates to:
  /// **'Mark as no-show'**
  String get counterMarkNoShow;

  /// No description provided for @counterNoShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as no-show?'**
  String get counterNoShowTitle;

  /// No description provided for @counterNoShowBody.
  ///
  /// In en, this message translates to:
  /// **'Use this only if the person did not come. In seniority mode they will be blocked from this service for 14 days.'**
  String get counterNoShowBody;

  /// No description provided for @counterNoShowDone.
  ///
  /// In en, this message translates to:
  /// **'Marked as no-show'**
  String get counterNoShowDone;

  /// No description provided for @counterNoShowFailed.
  ///
  /// In en, this message translates to:
  /// **'No matching appointment to mark'**
  String get counterNoShowFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'am',
    'ar',
    'bn',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'he',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'sw',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
