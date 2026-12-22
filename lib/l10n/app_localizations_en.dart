// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Fair Queue';

  @override
  String get notConfigured =>
      'This build has no server address.\nRebuild with SUPABASE_URL and SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get retry => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'Device language';

  @override
  String get modeLottery => 'Lottery';

  @override
  String get modeWeighted => 'Weighted lottery';

  @override
  String get modeFifo => 'First come, first served';

  @override
  String get modeLotteryHelp =>
      'Everyone registers during a period, then a lottery anyone can verify. Registration time does not matter.';

  @override
  String get modeWeightedHelp =>
      'Like the lottery, but people who lost in earlier windows get a bigger chance (up to 5 times).';

  @override
  String get modeFifoHelp =>
      'Whoever registers first gets the first slot. Suitable when there are enough slots for everyone.';

  @override
  String get errNotAllowed => 'You do not have permission for this action.';

  @override
  String get errWindowClosed => 'The registration window is closed.';

  @override
  String get errWindowOpen =>
      'This service already has an open window. Run its draw first.';

  @override
  String get errUserNotFound =>
      'No user with this email. They must sign in to the app once first.';

  @override
  String get errInvalidInput => 'Invalid data. Check the fields.';

  @override
  String get errSignIn => 'Sign in first.';

  @override
  String get errSlugTaken => 'This organization code is taken. Choose another.';

  @override
  String get errSlugFormat =>
      'Code: lowercase English letters, digits and hyphens, 3 to 30 characters.';

  @override
  String get errLogin => 'Wrong email or password.';

  @override
  String get errOffline => 'No internet connection.';

  @override
  String errGeneric(String details) {
    return 'Something went wrong: $details';
  }

  @override
  String get modeSeniority => 'Lottery with waiting seniority';

  @override
  String get modeSeniorityHelp =>
      'A lottery, but whoever has lost several times in a row gets a guaranteed slot next time. Nobody waits forever.';

  @override
  String get errPlanRequired =>
      'This allocation mode is not in your organization\'s plan. Upgrade the plan first.';

  @override
  String get errNoShowPenalty =>
      'You missed your last appointment, so you cannot register for this service for a few days.';

  @override
  String get errIdRequired =>
      'The seniority mode needs an ID field (e.g. national ID) so each person is counted once.';

  @override
  String get errPlanLimit =>
      'You have reached your plan\'s limit. Upgrade the plan to add more.';

  @override
  String get plansNameBusiness => 'Business';

  @override
  String get plansSuitsBusiness =>
      'For large centers that serve thousands of customers every month.';

  @override
  String plansMonthly(String n) {
    return 'Up to $n registrations a month';
  }

  @override
  String get plansMonthlyUnlimited => 'Unlimited registrations';

  @override
  String get plansVolumeNote =>
      'The price follows your size: when your customers outgrow your plan, you move to the next one. Customers are never turned away.';

  @override
  String usageOf(String used, String limit) {
    return 'This month: $used of $limit registrations';
  }

  @override
  String usageUnlimited(String used) {
    return 'This month: $used registrations';
  }

  @override
  String get usageNear =>
      'You have used most of your plan this month. Upgrade to keep opening windows.';

  @override
  String usageGrace(String date) {
    return 'You passed your plan\'s limit. Customers can still register, and you can open new windows until $date. After that, upgrade.';
  }

  @override
  String get usageBlocked =>
      'You passed your plan\'s limit. Upgrade to open new windows. Open windows and bookings are not affected.';

  @override
  String get errStoreUnavailable =>
      'Google Play isn\'t available on this device. Install or update Google Play, then try again.';

  @override
  String get homeNavEntries => 'Bookings';

  @override
  String get homeNavOrgs => 'My orgs';

  @override
  String get homeNavAbout => 'About';

  @override
  String get aboutDeleteAccount => 'Delete my account';

  @override
  String get aboutDeleteTitle => 'Delete your account?';

  @override
  String get aboutDeleteBody =>
      'This permanently deletes your account and your registrations, and any organization where you are the only admin. This cannot be undone.';

  @override
  String get authTagline =>
      'Appointments without the race or the brokers, for any organization that books customers.';

  @override
  String get authConfirmSent =>
      'We sent a confirmation link to your email. Open it on this phone and the app will sign you in.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Invalid email';

  @override
  String get authPassword => 'Password';

  @override
  String authPasswordShort(int count) {
    return 'At least $count characters';
  }

  @override
  String get authSignUp => 'Create account';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authHaveAccount => 'I have an account: sign in';

  @override
  String get authNoAccount => 'No account yet: create one';

  @override
  String get homeTabExplore => 'Find';

  @override
  String get homeTabEntries => 'My bookings';

  @override
  String get homeTabOrgs => 'My orgs';

  @override
  String get homeTabAbout => 'About';

  @override
  String get homeExploreTitle => 'Find an organization';

  @override
  String get homeExploreHero =>
      'Hello! Enter an organization\'s code to see its services and register.';

  @override
  String get homeEnterCode => 'Enter the organization code';

  @override
  String get homeEnterCodeHelp =>
      'The organization gives you a code like clinic-sami, or a QR code to scan.';

  @override
  String get homeOpen => 'Open';

  @override
  String get homeExploreNote =>
      'A general app for any organization, most useful when demand exceeds available slots. Details in \"About\".';

  @override
  String get homeEntriesHero =>
      'Every appointment you registered for, and its result.';

  @override
  String get homeEntriesEmpty =>
      'You haven\'t registered for any appointment yet.';

  @override
  String get homeStatusCancelled => 'Cancelled';

  @override
  String homeStatusRegistered(String time) {
    return 'Registered · draw $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Your appointment: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Waiting list · your rank $rank';
  }

  @override
  String get homeOrgsHero => 'Organizations you manage or work at.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Staff';

  @override
  String get homeOrgsEmpty =>
      'You don\'t manage any organization. If you book appointments for customers, create yours.';

  @override
  String get homeCreateOrg => 'Create a new organization';

  @override
  String get aboutHero => 'Fair appointments: no race, no bots, no brokers.';

  @override
  String get aboutWhoTitle => 'Who is this app for?';

  @override
  String get aboutWhoBody =>
      'Any organization that books appointments for customers: a clinic, university, training center, shop, service office or government agency.';

  @override
  String get aboutWhereTitle => 'Where does it help most?';

  @override
  String get aboutWhereBody =>
      'When demand exceeds available slots, people race in the first second, bots grab slots and brokers resell them:';

  @override
  String get aboutWhereList =>
      '• A doctor booked out for months\n• Course registration with limited seats\n• A limited product release\n• A crowded public service';

  @override
  String get aboutWhenNotTitle => 'When don\'t you need it?';

  @override
  String get aboutWhenNotBody =>
      'If your slots are enough for everyone, any normal booking app will do. You can also choose \"first come, first served\" here and it works like normal booking.';

  @override
  String get aboutHowTitle => 'How does it work?';

  @override
  String get aboutHowBody =>
      '1. The organization opens a registration window and publishes a fingerprint of a secret number before registration starts.\n2. Everyone registers once, any time during the window. Speed doesn\'t help.\n3. After closing, the draw runs and the secret is revealed, so anyone can redo the calculation on their phone and get the same result.\n4. An appointment belongs to its owner and can\'t be transferred. If cancelled, it goes automatically to the next in line.';

  @override
  String get aboutFairTitle =>
      'Why not first come, first served? Is the lottery fair?';

  @override
  String get aboutFairBody =>
      '• When slots are fewer than applicants, first-come rewards bots, faster internet and brokers who grab every slot in the first second and resell them.\n• In the lottery, everyone who registers before the deadline has exactly the same chance. Registering early gains nothing and registering later loses nothing; the deadline is public.\n• In weighted mode, those who lost before get extra chances, up to 5x.\n• Anyone can verify the draw themselves.\n• If there are enough slots for everyone, the organization can choose \"first come, first served\".';

  @override
  String get aboutSignOut => 'Sign out';

  @override
  String get orgTitle => 'Organization';

  @override
  String get orgNotFound => 'No organization with this code.';

  @override
  String get orgYouAdmin => 'You manage this organization';

  @override
  String get orgYouStaff => 'You work at this organization';

  @override
  String get orgManage => 'Manage organization and services';

  @override
  String get orgNoServices => 'No services yet.';

  @override
  String get orgNoWindow => 'No registration window right now';

  @override
  String orgDrawn(String slots) {
    return 'Draw done · $slots slots';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Registration open until $time · $slots slots · $count registered';
  }

  @override
  String get orgClosed => 'Registration ended · awaiting the draw';

  @override
  String get orgOpen => 'Open';

  @override
  String get orgClosedChip => 'Closed';

  @override
  String get winTitle => 'Appointments';

  @override
  String get winDrawn => 'Draw done';

  @override
  String get winOpen => 'Registration open';

  @override
  String get winClosed => 'Registration closed';

  @override
  String winClosesAt(String time) {
    return 'Registration closes: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Registration closed: $time';
  }

  @override
  String get winCommitLabel =>
      'Fingerprint of the secret number, published before registration';

  @override
  String get winCloseAndAssign => 'Close registration and assign slots';

  @override
  String get winCloseAndDraw => 'Close registration and run the draw';

  @override
  String get winDrawConfirmTitle => 'Run the draw?';

  @override
  String get winDrawConfirmBody =>
      'Registration will close immediately. This cannot be undone.';

  @override
  String get winDrawDone => 'Draw complete';

  @override
  String get winCounterCheck => 'Counter check';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'This account or $idLabel is already registered. One registration per person.';
  }

  @override
  String get winIdentifier => 'identifier';

  @override
  String get winClosedNotRegistered =>
      'Registration is closed. You didn\'t register for this window.';

  @override
  String get winRegisterOnce => 'Register once';

  @override
  String get winNoRush =>
      'No need to hurry: the first to register equals the last.';

  @override
  String get winFullName => 'Full name';

  @override
  String get winEnterName => 'Enter your name';

  @override
  String get winIdentHelper =>
      'Stored as an encrypted fingerprint, not as a number. You\'ll be asked for it at the counter.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Enter $idLabel';
  }

  @override
  String get winRegister => 'Register';

  @override
  String get winYouCancelled =>
      'You cancelled your registration in this window.';

  @override
  String get winCancelConfirmTitle => 'Cancel registration?';

  @override
  String get winCancelLoseSlot =>
      'Your slot will go to the next in line and can\'t be recovered.';

  @override
  String get winCancelNoDraw => 'You won\'t enter the draw.';

  @override
  String get winCancelled => 'Cancelled';

  @override
  String get winCancelMine => 'Cancel my registration';

  @override
  String get winYouAreRegistered => 'You\'re registered';

  @override
  String winDrawAfter(String time) {
    return 'The draw runs after $time. Come back then to see your result.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You have $count chances because you didn\'t win in earlier windows.',
      one: 'You have 1 chance',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'You\'re on the waiting list';

  @override
  String winWaitlistRank(int rank) {
    return 'Your position is $rank. If someone ahead of you cancels, their slot moves to you automatically.';
  }

  @override
  String get winYouGotSlot => 'You have an appointment';

  @override
  String get winShowCode =>
      'Show this code at the counter. It can\'t be transferred to anyone else.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Show this code with your $idLabel at the counter. It can\'t be transferred to anyone else.';
  }

  @override
  String get winStatAttempts => 'Requests sent';

  @override
  String get winStatRegistered => 'Registered';

  @override
  String get winStatRejected => 'Duplicates rejected';

  @override
  String get winStatSlots => 'Available slots';

  @override
  String get winBoardTitle => 'Public result';

  @override
  String get winBoardHint =>
      'Long-press a name to cancel their appointment (e.g. no-show).';

  @override
  String get winBoardEmpty => 'Nobody registered.';

  @override
  String get winStatusCancelled => 'Cancelled';

  @override
  String get winStatusWaitlist => 'Waiting list';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chances',
      one: '1 chance',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'You';

  @override
  String winCancelEntryTitle(String name) {
    return 'Cancel $name\'s appointment?';
  }

  @override
  String get winCancelEntryBody => 'It will go to the next in line.';

  @override
  String get winVerifyBadCommit =>
      'The secret number doesn\'t match the fingerprint published before registration.';

  @override
  String get winVerifyOk =>
      'The secret number matches the fingerprint, and the order computed on your phone matches the published one exactly.';

  @override
  String get winVerifyBadOrder =>
      'The secret number is correct, but the published order doesn\'t match the computation!';

  @override
  String get winVerifyTitle => 'Trust no one: verify it yourself';

  @override
  String get winVerifyBody =>
      'This is the secret number revealed after the draw. Your phone computes the order from it without asking the server.';

  @override
  String get winVerifyButton => 'Recompute on my phone';

  @override
  String get counterTitle => 'Counter check';

  @override
  String get counterCode => 'Appointment code';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel shown';
  }

  @override
  String get counterCheck => 'Check';

  @override
  String get counterValid => 'Valid appointment';

  @override
  String get counterNoMatch =>
      'No match: the code is wrong, cancelled, or doesn\'t belong to this person.';

  @override
  String get adminNewOrg => 'New organization';

  @override
  String get adminNewOrgIntro =>
      'The app works for any organization that schedules appointments. It helps most when demand for your slots exceeds what you can serve: the lottery ends the race, bot booking and slot reselling.';

  @override
  String get adminOrgDetails => 'Organization details';

  @override
  String get adminOrgName => 'Organization name';

  @override
  String get adminOrgNameHint => 'Dr. Sami\'s Clinic';

  @override
  String get adminEnterName => 'Enter the name';

  @override
  String get adminShareCode => 'Share code';

  @override
  String get adminShareCodeHelper => 'Customers type this code';

  @override
  String get adminSlugInvalid =>
      'Lowercase English letters, digits and hyphens (3–30)';

  @override
  String get adminShortDescOptional => 'Short description (optional)';

  @override
  String get adminCreate => 'Create';

  @override
  String get adminShareTitle => 'Share your organization with customers';

  @override
  String get adminShareHint =>
      'Customers type this code in \"Find an organization\".';

  @override
  String get adminServices => 'Services';

  @override
  String get adminNoServices => 'No services yet';

  @override
  String get adminEdit => 'Edit';

  @override
  String get adminOpenWindowTooltip => 'Open a registration window';

  @override
  String get adminAddService => 'Add service';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Staff check appointments at the counter and cancel no-shows. Admins manage everything. The person must sign in to the app once before being added.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Staff';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Customer';

  @override
  String get adminAdded => 'Added';

  @override
  String get adminAdd => 'Add';

  @override
  String get adminNewService => 'New service';

  @override
  String get adminEditService => 'Edit service';

  @override
  String get adminServiceDetails => 'Service details';

  @override
  String get adminServiceName => 'Service name';

  @override
  String get adminServiceNameHint => 'First visit';

  @override
  String get adminBranchOptional => 'Branch or location (optional)';

  @override
  String get adminDescOptional => 'Description (optional)';

  @override
  String get adminAllocationMode => 'How slots are allocated';

  @override
  String get adminPreventDuplicates => 'Prevent duplicate registration';

  @override
  String get adminPreventDuplicatesHelp =>
      'Always: one registration per account. You can also require a number that is checked at the counter, so one person cannot register with several accounts.';

  @override
  String get adminRequireId => 'Ask the customer for an ID number';

  @override
  String get adminFieldName => 'Field name';

  @override
  String get adminFieldNameHint => 'ID number, file number, student number…';

  @override
  String get adminEnterFieldName => 'Enter the field name';

  @override
  String get adminSave => 'Save';

  @override
  String get adminSaved => 'Saved';

  @override
  String adminWindowTitle(String name) {
    return 'Window: $name';
  }

  @override
  String get adminWhenCloses => 'When does registration close?';

  @override
  String get adminFifoCloseHint =>
      'You can also hand out slots earlier from the window page.';

  @override
  String get adminLotteryCloseHint =>
      'Then press \"Run the lottery\" on the window page. You can also run it early.';

  @override
  String get adminSlotsToHandOut => 'Slots to hand out';

  @override
  String adminFromDay(String date) {
    return 'From $date';
  }

  @override
  String get adminDaysCount => 'Number of days';

  @override
  String adminFromTime(String time) {
    return 'From $time';
  }

  @override
  String adminToTime(String time) {
    return 'To $time';
  }

  @override
  String get adminSlotLength => 'Slot length';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total: $count slots',
      one: 'Total: 1 slot',
      zero: 'No slots',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'The first slot must be after registration closes.';

  @override
  String adminMaxSlots(int max) {
    return 'At most $max slots per window.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count more';
  }

  @override
  String get adminRegistrationOpened => 'Registration opened';

  @override
  String get adminOpenAndPublish =>
      'Open registration and publish the secret\'s fingerprint';

  @override
  String get plansNameFree => 'Free';

  @override
  String get plansNameFair => 'Fair';

  @override
  String get plansNameSeniority => 'Seniority';

  @override
  String get plansTitle => 'Plans & prices';

  @override
  String get plansHero =>
      'The organization pays for the plan. Customers always register for free.';

  @override
  String plansCurrentIs(String plan) {
    return 'Current plan: $plan';
  }

  @override
  String get plansCurrent => 'Current plan';

  @override
  String get plansUpgrade => 'Upgrade';

  @override
  String get plansChoose => 'Choose';

  @override
  String plansUpgraded(String plan) {
    return 'Your organization is now on the $plan plan';
  }

  @override
  String get plansFreePrice => 'Free';

  @override
  String plansPerMonth(String price) {
    return '$price / month';
  }

  @override
  String get plansSuitsFree =>
      'For places where demand rarely exceeds the slots: first come, first served.';

  @override
  String get plansSuitsFair =>
      'For busy places where people race for slots: a fair, checkable lottery ends the race and the bots.';

  @override
  String get plansSuitsSeniority =>
      'For scarce slots where some people keep losing: those who waited longest get a guaranteed turn.';

  @override
  String get plansFeatFifo => 'First come, first served';

  @override
  String get plansFeatOneEntry => 'One entry per ID';

  @override
  String get plansFeatSlotOwner =>
      'Slot bound to its owner, checked at the counter';

  @override
  String get plansFeatReassign => 'Cancelled slots reassigned automatically';

  @override
  String get plansFeatLottery => 'Lottery: no race at the opening second';

  @override
  String get plansFeatWeighted =>
      'Weighted lottery (priority groups get more chances)';

  @override
  String get plansFeatVerifiable => 'Verifiable draw anyone can check';

  @override
  String get plansFeatNoSprint => 'No sprint at the second registration opens';

  @override
  String get plansFeatBots => 'Bots get just one entry, like everyone';

  @override
  String get plansFeatSeniority =>
      'Lottery with waiting seniority: after N losses in a row, a guaranteed slot';

  @override
  String get plansFeatNoShow => 'No-shows blocked for 14 days';

  @override
  String get plansCompareTitle => 'Fair comparison';

  @override
  String get plansRowPrice => 'Free registration for customers';

  @override
  String get plansRowOneEntry => 'One entry per person';

  @override
  String get plansRowNoRace => 'No race for the first second';

  @override
  String get plansRowBots => 'Bots have no advantage';

  @override
  String get plansRowVerifiable => 'Result can be verified';

  @override
  String get plansRowPriority => 'Rewards those who waited';

  @override
  String get plansRowLosers => 'Guaranteed slot after repeated losses';

  @override
  String get plansRowNoShow => 'Penalty for no-shows';

  @override
  String get plansCompareLegend =>
      '✓ included · ◐ partly (weighted lottery gives more chances, not a guarantee) · ✗ not included';

  @override
  String get plansNote =>
      'Customers always register for free. Subscriptions renew monthly via Google Play and can be cancelled anytime.';

  @override
  String get plansTestMode => 'Test mode: no real payment';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Your plan decides which allocation modes your services can use.';

  @override
  String get adminPlansButton => 'Plans & prices';

  @override
  String adminNeedsPlan(String plan) {
    return 'needs $plan';
  }

  @override
  String get adminSeniorTitle => 'Waiting seniority';

  @override
  String get adminSeniorAfter => 'Losses before a guaranteed slot';

  @override
  String get adminSeniorAfterHelp =>
      'Whoever lost this many draws in a row gets a slot first (2–10).';

  @override
  String get adminSeniorShare => 'Max % of slots guaranteed';

  @override
  String get adminSeniorShareHelp =>
      'The rest are drawn by lottery as usual (10–100).';

  @override
  String get adminSeniorDays => 'Days before losses expire';

  @override
  String get adminSeniorDaysHelp => 'Older losses no longer count (7–365).';

  @override
  String get adminSeniorNoShow =>
      'People who miss their slot are blocked for 14 days; staff mark no-shows at the counter.';

  @override
  String get adminSeniorNeedsId =>
      'Required for seniority, so losses follow the person.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Enter a whole number from $min to $max';
  }

  @override
  String get aboutPlansTitle => 'Plans';

  @override
  String get aboutPlansBody =>
      'Organizations choose a plan; customers always register for free.';

  @override
  String get aboutPlanFree => 'first come, first served.';

  @override
  String get aboutPlanFair =>
      'per month: lottery, weighted lottery, verifiable draw, no race, bots get one entry.';

  @override
  String get aboutPlanSeniority =>
      'per month: everything in Fair plus a guaranteed slot after repeated losses and a block for no-shows.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Waiting seniority: anyone who has lost $after draws in a row gets a guaranteed slot this time. Up to $share% of the slots go to the longest-waiting, the rest by lottery.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You have waited $n rounds.',
      one: 'You have waited 1 round.',
      zero: 'You have not lost a draw yet.',
    );
    return '$_temp0 After $after losses in a row, your slot is guaranteed.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n of $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'You qualify for a guaranteed slot this round (up to $share% of slots go to the longest-waiting).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seniority · waited $n rounds',
      one: 'Seniority · waited 1 round',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Rows marked Seniority are ranked first (most losses first), then everyone else by lottery score. The check recomputes this too.';

  @override
  String get counterMarkNoShow => 'Mark as no-show';

  @override
  String get counterNoShowTitle => 'Mark as no-show?';

  @override
  String get counterNoShowBody =>
      'Use this only if the person did not come. In seniority mode they will be blocked from this service for 14 days.';

  @override
  String get counterNoShowDone => 'Marked as no-show';

  @override
  String get counterNoShowFailed => 'No matching appointment to mark';
}
