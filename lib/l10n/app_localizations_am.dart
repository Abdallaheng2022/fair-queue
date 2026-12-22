// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appName => 'ፍትሐዊ ወረፋ';

  @override
  String get notConfigured =>
      'ይህ ስሪት የአገልጋይ አድራሻ የለውም።\nበSUPABASE_URL እና SUPABASE_ANON_KEY እንደገና ይገንቡ።';

  @override
  String get copy => 'ቅዳ';

  @override
  String get copied => 'ተቀድቷል';

  @override
  String get retry => 'እንደገና ይሞክሩ';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get confirm => 'አረጋግጥ';

  @override
  String get language => 'ቋንቋ';

  @override
  String get systemLanguage => 'የመሣሪያው ቋንቋ';

  @override
  String get modeLottery => 'ዕጣ';

  @override
  String get modeWeighted => 'ክብደት ያለው ዕጣ';

  @override
  String get modeFifo => 'ቀድሞ የመጣ ቀድሞ ይስተናገዳል';

  @override
  String get modeLotteryHelp =>
      'ሁሉም በአንድ ጊዜ ውስጥ ይመዘገባሉ፣ ከዚያም ማንም ሊያረጋግጠው የሚችል ዕጣ ይወጣል። የምዝገባ ሰዓት ለውጥ የለውም።';

  @override
  String get modeWeightedHelp =>
      'እንደ ዕጣው፣ ነገር ግን በቀደሙት መስኮቶች ያልደረሳቸው የበለጠ ዕድል ያገኛሉ (እስከ 5 እጥፍ)።';

  @override
  String get modeFifoHelp =>
      'መጀመሪያ የተመዘገበ የመጀመሪያውን ቀጠሮ ያገኛል። ቀጠሮዎች ለሁሉም ሲበቁ ተስማሚ ነው።';

  @override
  String get errNotAllowed => 'ለዚህ ተግባር ፈቃድ የለዎትም።';

  @override
  String get errWindowClosed => 'የምዝገባ መስኮቱ ተዘግቷል።';

  @override
  String get errWindowOpen => 'ይህ አገልግሎት አስቀድሞ ክፍት መስኮት አለው። መጀመሪያ ዕጣውን ያውጡ።';

  @override
  String get errUserNotFound =>
      'በዚህ ኢሜይል ተጠቃሚ የለም። መጀመሪያ አንድ ጊዜ ወደ መተግበሪያው መግባት አለባቸው።';

  @override
  String get errInvalidInput => 'ልክ ያልሆነ ውሂብ። መስኮቹን ያረጋግጡ።';

  @override
  String get errSignIn => 'መጀመሪያ ይግቡ።';

  @override
  String get errSlugTaken => 'ይህ የድርጅት ኮድ ተይዟል። ሌላ ይምረጡ።';

  @override
  String get errSlugFormat =>
      'ኮድ፦ ትናንሽ የእንግሊዝኛ ፊደላት፣ ቁጥሮች እና ሰረዞች፣ ከ3 እስከ 30 ቁምፊዎች።';

  @override
  String get errLogin => 'የተሳሳተ ኢሜይል ወይም የይለፍ ቃል።';

  @override
  String get errOffline => 'የበይነመረብ ግንኙነት የለም።';

  @override
  String errGeneric(String details) {
    return 'የሆነ ችግር ተፈጥሯል፦ $details';
  }

  @override
  String get modeSeniority => 'የጥበቃ ቅድሚያ ያለው ዕጣ';

  @override
  String get modeSeniorityHelp =>
      'ዕጣ ነው፣ ነገር ግን በተከታታይ ብዙ ጊዜ የተሸነፈ በሚቀጥለው ጊዜ የተረጋገጠ ቀጠሮ ያገኛል። ማንም ለዘላለም አይጠብቅም።';

  @override
  String get errPlanRequired =>
      'ይህ የድልድል ዘዴ በድርጅትዎ ዕቅድ ውስጥ የለም። መጀመሪያ ዕቅዱን ያሻሽሉ።';

  @override
  String get errNoShowPenalty =>
      'የመጨረሻ ቀጠሮዎ ላይ አልተገኙም፣ ስለዚህ ለጥቂት ቀናት ለዚህ አገልግሎት መመዝገብ አይችሉም።';

  @override
  String get errIdRequired =>
      'የቅድሚያ ዘዴው እያንዳንዱ ሰው አንድ ጊዜ ብቻ እንዲቆጠር የመታወቂያ መስክ (ለምሳሌ ብሔራዊ መታወቂያ) ይፈልጋል።';

  @override
  String get errPlanLimit => 'የዕቅድዎ ገደብ ላይ ደርሰዋል። ተጨማሪ ለማከል ዕቅዱን ያሻሽሉ።';

  @override
  String get plansNameBusiness => 'ቢዝነስ';

  @override
  String get plansSuitsBusiness => 'በየወሩ በሺዎች የሚቆጠሩ ደንበኞችን ለሚያገለግሉ ትላልቅ ማዕከላት።';

  @override
  String plansMonthly(String n) {
    return 'በወር እስከ $n ምዝገባ';
  }

  @override
  String get plansMonthlyUnlimited => 'ያልተገደበ ምዝገባ';

  @override
  String get plansVolumeNote =>
      'ዋጋው መጠንዎን ይከተላል፦ ደንበኞችዎ ከዕቅድዎ ሲበልጡ ወደ ቀጣዩ ይሸጋገራሉ። ምንም ደንበኛ አይመለስም።';

  @override
  String usageOf(String used, String limit) {
    return 'በዚህ ወር፦ ከ$limit $used ምዝገባ';
  }

  @override
  String usageUnlimited(String used) {
    return 'በዚህ ወር፦ $used ምዝገባ';
  }

  @override
  String get usageNear =>
      'በዚህ ወር አብዛኛውን ዕቅድዎን ተጠቅመዋል። መስኮቶችን መክፈት ለመቀጠል ዕቅዱን ያሻሽሉ።';

  @override
  String usageGrace(String date) {
    return 'የዕቅድዎን ገደብ አልፈዋል። ደንበኞች አሁንም መመዝገብ ይችላሉ፣ እስከ $date ድረስ አዲስ መስኮቶችን መክፈት ይችላሉ። ከዚያ በኋላ ዕቅዱን ያሻሽሉ።';
  }

  @override
  String get usageBlocked =>
      'የዕቅድዎን ገደብ አልፈዋል። አዲስ መስኮቶችን ለመክፈት ዕቅዱን ያሻሽሉ። ክፍት መስኮቶችና ቀጠሮዎች አይነኩም።';

  @override
  String get errStoreUnavailable =>
      'Google Play በዚህ መሣሪያ ላይ አይገኝም። Google Playን ይጫኑ ወይም ያዘምኑ፣ ከዚያ እንደገና ይሞክሩ።';

  @override
  String get homeNavEntries => 'ቀጠሮዎች';

  @override
  String get homeNavOrgs => 'ድርጅቶች';

  @override
  String get homeNavAbout => 'ስለ';

  @override
  String get aboutDeleteAccount => 'መለያዬን ሰርዝ';

  @override
  String get aboutDeleteTitle => 'መለያዎን ይሰርዙ?';

  @override
  String get aboutDeleteBody =>
      'መለያዎና ምዝገባዎችዎ ለዘለቄታው ይሰረዛሉ፣ እርስዎ ብቸኛ አስተዳዳሪ የሆኑበት ድርጅትም አብሮ ይሰረዛል። ይህ ሊቀለበስ አይችልም።';

  @override
  String get authTagline =>
      'ያለ ሽሚያ እና ያለ ደላሎች ቀጠሮዎች፣ ደንበኞችን ለሚያስቀጥር ማንኛውም ድርጅት።';

  @override
  String get authConfirmSent =>
      'ወደ ኢሜይልዎ የማረጋገጫ አገናኝ ልከናል። በዚህ ስልክ ይክፈቱት እና መተግበሪያው ያስገባዎታል።';

  @override
  String get authEmail => 'ኢሜይል';

  @override
  String get authEmailInvalid => 'ልክ ያልሆነ ኢሜይል';

  @override
  String get authPassword => 'የይለፍ ቃል';

  @override
  String authPasswordShort(int count) {
    return 'ቢያንስ $count ቁምፊዎች';
  }

  @override
  String get authSignUp => 'መለያ ፍጠር';

  @override
  String get authSignIn => 'ግባ';

  @override
  String get authHaveAccount => 'መለያ አለኝ፦ ግባ';

  @override
  String get authNoAccount => 'መለያ የለኝም፦ ፍጠር';

  @override
  String get homeTabExplore => 'ፈልግ';

  @override
  String get homeTabEntries => 'ቀጠሮዎቼ';

  @override
  String get homeTabOrgs => 'ድርጅቶቼ';

  @override
  String get homeTabAbout => 'ስለ';

  @override
  String get homeExploreTitle => 'ድርጅት ይፈልጉ';

  @override
  String get homeExploreHero => 'ሰላም! አገልግሎቶቹን ለማየት እና ለመመዝገብ የድርጅቱን ኮድ ያስገቡ።';

  @override
  String get homeEnterCode => 'የድርጅቱን ኮድ ያስገቡ';

  @override
  String get homeEnterCodeHelp =>
      'ድርጅቱ እንደ clinic-sami ያለ ኮድ ወይም የሚቃኝ QR ኮድ ይሰጥዎታል።';

  @override
  String get homeOpen => 'ክፈት';

  @override
  String get homeExploreNote =>
      'ለማንኛውም ድርጅት የሚሆን አጠቃላይ መተግበሪያ፣ ፍላጎት ካሉት ቀጠሮዎች ሲበልጥ በጣም ጠቃሚ ነው። ዝርዝሩ በ\"ስለ\" ውስጥ።';

  @override
  String get homeEntriesHero => 'የተመዘገቡባቸው ቀጠሮዎች ሁሉ እና ውጤታቸው።';

  @override
  String get homeEntriesEmpty => 'እስካሁን ለምንም ቀጠሮ አልተመዘገቡም።';

  @override
  String get homeStatusCancelled => 'ተሰርዟል';

  @override
  String homeStatusRegistered(String time) {
    return 'ተመዝግበዋል · ዕጣ $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'ቀጠሮዎ፦ $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'የተጠባባቂ ዝርዝር · ደረጃዎ $rank';
  }

  @override
  String get homeOrgsHero => 'የሚያስተዳድሯቸው ወይም የሚሠሩባቸው ድርጅቶች።';

  @override
  String get homeRoleAdmin => 'አስተዳዳሪ';

  @override
  String get homeRoleStaff => 'ሠራተኛ';

  @override
  String get homeOrgsEmpty =>
      'ምንም ድርጅት አያስተዳድሩም። ለደንበኞች ቀጠሮ የሚይዙ ከሆነ የራስዎን ይፍጠሩ።';

  @override
  String get homeCreateOrg => 'አዲስ ድርጅት ፍጠር';

  @override
  String get aboutHero => 'ፍትሐዊ ቀጠሮዎች፦ ሽሚያ የለም፣ ቦት የለም፣ ደላላ የለም።';

  @override
  String get aboutWhoTitle => 'ይህ መተግበሪያ ለማን ነው?';

  @override
  String get aboutWhoBody =>
      'ለደንበኞች ቀጠሮ ለሚይዝ ማንኛውም ድርጅት፦ ክሊኒክ፣ ዩኒቨርሲቲ፣ የሥልጠና ማዕከል፣ ሱቅ፣ የአገልግሎት ቢሮ ወይም የመንግሥት ተቋም።';

  @override
  String get aboutWhereTitle => 'በጣም የሚረዳው የት ነው?';

  @override
  String get aboutWhereBody =>
      'ፍላጎት ካሉት ቀጠሮዎች ሲበልጥ ሰዎች በመጀመሪያው ሰከንድ ይሽቀዳደማሉ፣ ቦቶች ቀጠሮዎችን ይነጥቃሉ፣ ደላሎችም እንደገና ይሸጧቸዋል፦';

  @override
  String get aboutWhereList =>
      '• ለወራት የተያዘ ሐኪም\n• ውስን ቦታ ያለው የኮርስ ምዝገባ\n• ውስን የምርት ልቀት\n• የተጨናነቀ የሕዝብ አገልግሎት';

  @override
  String get aboutWhenNotTitle => 'መቼ አያስፈልግዎትም?';

  @override
  String get aboutWhenNotBody =>
      'ቀጠሮዎችዎ ለሁሉም የሚበቁ ከሆነ ማንኛውም መደበኛ የቀጠሮ መተግበሪያ ይበቃል። እዚህም \"ቀድሞ የመጣ ቀድሞ ይስተናገዳል\"ን መምረጥ ይችላሉ እና እንደ መደበኛ ቀጠሮ ይሠራል።';

  @override
  String get aboutHowTitle => 'እንዴት ይሠራል?';

  @override
  String get aboutHowBody =>
      '1. ድርጅቱ የምዝገባ መስኮት ይከፍታል እና ምዝገባ ከመጀመሩ በፊት የሚስጥር ቁጥር አሻራ ያትማል።\n2. ሁሉም በመስኮቱ ጊዜ ውስጥ በማንኛውም ሰዓት አንድ ጊዜ ይመዘገባል። ፍጥነት አይጠቅምም።\n3. ከተዘጋ በኋላ ዕጣው ይወጣል እና ሚስጥሩ ይገለጣል፤ ስለዚህ ማንም ስሌቱን በስልኩ ደግሞ ተመሳሳይ ውጤት ማግኘት ይችላል።\n4. ቀጠሮ የባለቤቱ ነው እና ሊተላለፍ አይችልም። ከተሰረዘ በራስ-ሰር ወደ ተከታዩ ይሄዳል።';

  @override
  String get aboutFairTitle => 'ለምን ቀድሞ የመጣ ቀድሞ አይሆንም? ዕጣው ፍትሐዊ ነው?';

  @override
  String get aboutFairBody =>
      '• ቀጠሮዎች ከአመልካቾች ሲያንሱ፣ ቀድሞ የመጣ የሚለው ዘዴ ቦቶችን፣ ፈጣን በይነመረብን እና በመጀመሪያው ሰከንድ ሁሉንም ቀጠሮ ነጥቀው እንደገና የሚሸጡ ደላሎችን ይጠቅማል።\n• በዕጣው፣ ከመጨረሻው ቀን በፊት የሚመዘገብ ሁሉ ፍጹም እኩል ዕድል አለው። ቀድሞ መመዝገብ ምንም አያስገኝም፣ ዘግይቶ መመዝገብም ምንም አያሳጣም፤ የመጨረሻው ቀን ይፋዊ ነው።\n• ክብደት ባለው ሁኔታ፣ ቀድሞ ያልደረሳቸው ተጨማሪ ዕድል ያገኛሉ፣ እስከ 5x።\n• ማንም ዕጣውን በራሱ ማረጋገጥ ይችላል።\n• ቀጠሮዎች ለሁሉም ከበቁ፣ ድርጅቱ \"ቀድሞ የመጣ ቀድሞ ይስተናገዳል\"ን መምረጥ ይችላል።';

  @override
  String get aboutSignOut => 'ውጣ';

  @override
  String get orgTitle => 'ድርጅት';

  @override
  String get orgNotFound => 'በዚህ ኮድ ድርጅት የለም።';

  @override
  String get orgYouAdmin => 'ይህን ድርጅት ያስተዳድራሉ';

  @override
  String get orgYouStaff => 'በዚህ ድርጅት ይሠራሉ';

  @override
  String get orgManage => 'ድርጅቱን እና አገልግሎቶቹን አስተዳድር';

  @override
  String get orgNoServices => 'እስካሁን አገልግሎቶች የሉም።';

  @override
  String get orgNoWindow => 'አሁን የምዝገባ መስኮት የለም';

  @override
  String orgDrawn(String slots) {
    return 'ዕጣ ወጥቷል · $slots ቀጠሮዎች';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'ምዝገባ እስከ $time ክፍት ነው · $slots ቀጠሮዎች · $count ተመዝግበዋል';
  }

  @override
  String get orgClosed => 'ምዝገባ አብቅቷል · ዕጣውን በመጠበቅ ላይ';

  @override
  String get orgOpen => 'ክፍት';

  @override
  String get orgClosedChip => 'ዝግ';

  @override
  String get winTitle => 'ቀጠሮዎች';

  @override
  String get winDrawn => 'ዕጣ ወጥቷል';

  @override
  String get winOpen => 'ምዝገባ ክፍት ነው';

  @override
  String get winClosed => 'ምዝገባ ተዘግቷል';

  @override
  String winClosesAt(String time) {
    return 'ምዝገባ የሚዘጋው፦ $time';
  }

  @override
  String winClosedAt(String time) {
    return 'ምዝገባ የተዘጋው፦ $time';
  }

  @override
  String get winCommitLabel => 'ከምዝገባ በፊት የታተመ የሚስጥር ቁጥሩ አሻራ';

  @override
  String get winCloseAndAssign => 'ምዝገባውን ዝጋ እና ቀጠሮዎችን መድብ';

  @override
  String get winCloseAndDraw => 'ምዝገባውን ዝጋ እና ዕጣውን አውጣ';

  @override
  String get winDrawConfirmTitle => 'ዕጣውን ይውጣ?';

  @override
  String get winDrawConfirmBody => 'ምዝገባው ወዲያውኑ ይዘጋል። ይህ ሊቀለበስ አይችልም።';

  @override
  String get winDrawDone => 'ዕጣው ተጠናቋል';

  @override
  String get winCounterCheck => 'በመስኮት ማረጋገጫ';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'ይህ መለያ ወይም $idLabel አስቀድሞ ተመዝግቧል። ለአንድ ሰው አንድ ምዝገባ።';
  }

  @override
  String get winIdentifier => 'መለያ ቁጥር';

  @override
  String get winClosedNotRegistered => 'ምዝገባው ተዘግቷል። በዚህ መስኮት አልተመዘገቡም።';

  @override
  String get winRegisterOnce => 'አንድ ጊዜ ይመዝገቡ';

  @override
  String get winNoRush => 'መቸኮል አያስፈልግም፦ መጀመሪያ የተመዘገበ ከመጨረሻው ጋር እኩል ነው።';

  @override
  String get winFullName => 'ሙሉ ስም';

  @override
  String get winEnterName => 'ስምዎን ያስገቡ';

  @override
  String get winIdentHelper =>
      'እንደ ቁጥር ሳይሆን እንደ የተመሰጠረ አሻራ ይቀመጣል። በመስኮት ይጠየቃሉ።';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel ያስገቡ';
  }

  @override
  String get winRegister => 'ተመዝገብ';

  @override
  String get winYouCancelled => 'በዚህ መስኮት ምዝገባዎን ሰርዘዋል።';

  @override
  String get winCancelConfirmTitle => 'ምዝገባው ይሰረዝ?';

  @override
  String get winCancelLoseSlot => 'ቀጠሮዎ ወደ ተከታዩ ይሄዳል እና መልሶ ማግኘት አይቻልም።';

  @override
  String get winCancelNoDraw => 'በዕጣው አይሳተፉም።';

  @override
  String get winCancelled => 'ተሰርዟል';

  @override
  String get winCancelMine => 'ምዝገባዬን ሰርዝ';

  @override
  String get winYouAreRegistered => 'ተመዝግበዋል';

  @override
  String winDrawAfter(String time) {
    return 'ዕጣው ከ$time በኋላ ይወጣል። ውጤትዎን ለማየት ያኔ ይመለሱ።';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'በቀደሙት መስኮቶች ስላልደረሰዎት $count ዕድሎች አሉዎት።',
      one: '1 ዕድል አለዎት',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'በተጠባባቂ ዝርዝር ላይ ነዎት';

  @override
  String winWaitlistRank(int rank) {
    return 'ደረጃዎ $rank ነው። ከፊትዎ ያለ ሰው ከሰረዘ፣ ቀጠሮው በራስ-ሰር ወደ እርስዎ ይመጣል።';
  }

  @override
  String get winYouGotSlot => 'ቀጠሮ አለዎት';

  @override
  String get winShowCode => 'ይህን ኮድ በመስኮት ያሳዩ። ለሌላ ሰው ሊተላለፍ አይችልም።';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'ይህን ኮድ ከ$idLabelዎ ጋር በመስኮት ያሳዩ። ለሌላ ሰው ሊተላለፍ አይችልም።';
  }

  @override
  String get winStatAttempts => 'የተላኩ ጥያቄዎች';

  @override
  String get winStatRegistered => 'የተመዘገቡ';

  @override
  String get winStatRejected => 'ውድቅ የተደረጉ ድግግሞሾች';

  @override
  String get winStatSlots => 'ያሉ ቀጠሮዎች';

  @override
  String get winBoardTitle => 'ይፋዊ ውጤት';

  @override
  String get winBoardHint => 'ቀጠሮውን ለመሰረዝ ስምን ረዘም ብለው ይጫኑ (ለምሳሌ ያልመጣ)።';

  @override
  String get winBoardEmpty => 'ማንም አልተመዘገበም።';

  @override
  String get winStatusCancelled => 'ተሰርዟል';

  @override
  String get winStatusWaitlist => 'የተጠባባቂ ዝርዝር';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ዕድሎች',
      one: '1 ዕድል',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'እርስዎ';

  @override
  String winCancelEntryTitle(String name) {
    return 'የ$name ቀጠሮ ይሰረዝ?';
  }

  @override
  String get winCancelEntryBody => 'ወደ ተከታዩ ይሄዳል።';

  @override
  String get winVerifyBadCommit => 'የሚስጥር ቁጥሩ ከምዝገባ በፊት ከታተመው አሻራ ጋር አይዛመድም።';

  @override
  String get winVerifyOk =>
      'የሚስጥር ቁጥሩ ከአሻራው ጋር ይዛመዳል፣ በስልክዎ የተሰላው ቅደም ተከተልም ከታተመው ጋር ፍጹም ይመሳሰላል።';

  @override
  String get winVerifyBadOrder =>
      'የሚስጥር ቁጥሩ ትክክል ነው፣ ነገር ግን የታተመው ቅደም ተከተል ከስሌቱ ጋር አይዛመድም!';

  @override
  String get winVerifyTitle => 'ማንንም አይመኑ፦ ራስዎ ያረጋግጡ';

  @override
  String get winVerifyBody =>
      'ይህ ከዕጣው በኋላ የተገለጠው የሚስጥር ቁጥር ነው። ስልክዎ አገልጋዩን ሳይጠይቅ ቅደም ተከተሉን ከእሱ ያሰላል።';

  @override
  String get winVerifyButton => 'በስልኬ እንደገና አስላ';

  @override
  String get counterTitle => 'በመስኮት ማረጋገጫ';

  @override
  String get counterCode => 'የቀጠሮ ኮድ';

  @override
  String counterShownIdent(String idLabel) {
    return 'የቀረበው $idLabel';
  }

  @override
  String get counterCheck => 'አረጋግጥ';

  @override
  String get counterValid => 'ትክክለኛ ቀጠሮ';

  @override
  String get counterNoMatch => 'አይዛመድም፦ ኮዱ ስህተት ነው፣ ተሰርዟል ወይም የዚህ ሰው አይደለም።';

  @override
  String get adminNewOrg => 'አዲስ ድርጅት';

  @override
  String get adminNewOrgIntro =>
      'መተግበሪያው ቀጠሮ ለሚይዝ ማንኛውም ድርጅት ይሠራል። ለቀጠሮዎችዎ ያለው ፍላጎት ከሚያገለግሉት በላይ ሲሆን በጣም ይረዳል፦ ዕጣው ሽሚያን፣ የቦት ቀጠሮን እና ቀጠሮ እንደገና መሸጥን ያስቆማል።';

  @override
  String get adminOrgDetails => 'የድርጅት ዝርዝሮች';

  @override
  String get adminOrgName => 'የድርጅቱ ስም';

  @override
  String get adminOrgNameHint => 'የዶ/ር ሳሚ ክሊኒክ';

  @override
  String get adminEnterName => 'ስሙን ያስገቡ';

  @override
  String get adminShareCode => 'የማጋሪያ ኮድ';

  @override
  String get adminShareCodeHelper => 'ደንበኞች ይህን ኮድ ይተይባሉ';

  @override
  String get adminSlugInvalid => 'ትናንሽ የእንግሊዝኛ ፊደላት፣ ቁጥሮች እና ሰረዞች (3–30)';

  @override
  String get adminShortDescOptional => 'አጭር መግለጫ (አማራጭ)';

  @override
  String get adminCreate => 'ፍጠር';

  @override
  String get adminShareTitle => 'ድርጅትዎን ለደንበኞች ያጋሩ';

  @override
  String get adminShareHint => 'ደንበኞች ይህን ኮድ በ\"ድርጅት ይፈልጉ\" ውስጥ ይተይባሉ።';

  @override
  String get adminServices => 'አገልግሎቶች';

  @override
  String get adminNoServices => 'እስካሁን አገልግሎቶች የሉም';

  @override
  String get adminEdit => 'አርትዕ';

  @override
  String get adminOpenWindowTooltip => 'የምዝገባ መስኮት ክፈት';

  @override
  String get adminAddService => 'አገልግሎት አክል';

  @override
  String get adminTeam => 'ቡድን';

  @override
  String get adminTeamHelp =>
      'ሠራተኞች በመስኮት ቀጠሮዎችን ያረጋግጣሉ እና ያልመጡትን ይሰርዛሉ። አስተዳዳሪዎች ሁሉንም ያስተዳድራሉ። ሰውየው ከመታከሉ በፊት አንድ ጊዜ ወደ መተግበሪያው መግባት አለበት።';

  @override
  String get adminEmail => 'ኢሜይል';

  @override
  String get adminRoleStaff => 'ሠራተኛ';

  @override
  String get adminRoleAdmin => 'አስተዳዳሪ';

  @override
  String get adminRoleCustomer => 'ደንበኛ';

  @override
  String get adminAdded => 'ታክሏል';

  @override
  String get adminAdd => 'አክል';

  @override
  String get adminNewService => 'አዲስ አገልግሎት';

  @override
  String get adminEditService => 'አገልግሎት አርትዕ';

  @override
  String get adminServiceDetails => 'የአገልግሎት ዝርዝሮች';

  @override
  String get adminServiceName => 'የአገልግሎቱ ስም';

  @override
  String get adminServiceNameHint => 'የመጀመሪያ ጉብኝት';

  @override
  String get adminBranchOptional => 'ቅርንጫፍ ወይም ቦታ (አማራጭ)';

  @override
  String get adminDescOptional => 'መግለጫ (አማራጭ)';

  @override
  String get adminAllocationMode => 'ቀጠሮዎች እንዴት እንደሚመደቡ';

  @override
  String get adminPreventDuplicates => 'ድርብ ምዝገባን ከልክል';

  @override
  String get adminPreventDuplicatesHelp =>
      'ሁልጊዜ፦ በአንድ መለያ አንድ ምዝገባ። በተጨማሪም በመስኮት የሚረጋገጥ ቁጥር መጠየቅ ይችላሉ፣ ስለዚህ አንድ ሰው በብዙ መለያዎች መመዝገብ አይችልም።';

  @override
  String get adminRequireId => 'ደንበኛውን የመታወቂያ ቁጥር ይጠይቁ';

  @override
  String get adminFieldName => 'የመስኩ ስም';

  @override
  String get adminFieldNameHint => 'የመታወቂያ ቁጥር፣ የፋይል ቁጥር፣ የተማሪ ቁጥር…';

  @override
  String get adminEnterFieldName => 'የመስኩን ስም ያስገቡ';

  @override
  String get adminSave => 'አስቀምጥ';

  @override
  String get adminSaved => 'ተቀምጧል';

  @override
  String adminWindowTitle(String name) {
    return 'መስኮት፦ $name';
  }

  @override
  String get adminWhenCloses => 'ምዝገባው መቼ ይዘጋል?';

  @override
  String get adminFifoCloseHint => 'ቀጠሮዎችን ከመስኮቱ ገጽ ቀደም ብለውም ማደል ይችላሉ።';

  @override
  String get adminLotteryCloseHint =>
      'ከዚያ በመስኮቱ ገጽ ላይ \"ዕጣውን አውጣ\"ን ይጫኑ። ቀደም ብለውም ማውጣት ይችላሉ።';

  @override
  String get adminSlotsToHandOut => 'የሚታደሉ ቀጠሮዎች';

  @override
  String adminFromDay(String date) {
    return 'ከ$date';
  }

  @override
  String get adminDaysCount => 'የቀናት ብዛት';

  @override
  String adminFromTime(String time) {
    return 'ከ$time';
  }

  @override
  String adminToTime(String time) {
    return 'እስከ $time';
  }

  @override
  String get adminSlotLength => 'የቀጠሮ ርዝመት';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ደቂቃዎች',
      one: '1 ደቂቃ',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ጠቅላላ፦ $count ቀጠሮዎች',
      one: 'ጠቅላላ፦ 1 ቀጠሮ',
      zero: 'ቀጠሮዎች የሉም',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose => 'የመጀመሪያው ቀጠሮ ምዝገባ ከተዘጋ በኋላ መሆን አለበት።';

  @override
  String adminMaxSlots(int max) {
    return 'በአንድ መስኮት ቢበዛ $max ቀጠሮዎች።';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count ተጨማሪ';
  }

  @override
  String get adminRegistrationOpened => 'ምዝገባ ተከፍቷል';

  @override
  String get adminOpenAndPublish => 'ምዝገባውን ክፈት እና የሚስጥሩን አሻራ አትም';

  @override
  String get plansNameFree => 'ነጻ';

  @override
  String get plansNameFair => 'ፍትሐዊ';

  @override
  String get plansNameSeniority => 'ቅድሚያ';

  @override
  String get plansTitle => 'ዕቅዶችና ዋጋዎች';

  @override
  String get plansHero => 'ድርጅቱ ለዕቅዱ ይከፍላል። ደንበኞች ሁልጊዜ በነጻ ይመዘገባሉ።';

  @override
  String plansCurrentIs(String plan) {
    return 'የአሁኑ ዕቅድ፦ $plan';
  }

  @override
  String get plansCurrent => 'የአሁኑ ዕቅድ';

  @override
  String get plansUpgrade => 'አሻሽል';

  @override
  String get plansChoose => 'ምረጥ';

  @override
  String plansUpgraded(String plan) {
    return 'ድርጅትዎ አሁን በ$plan ዕቅድ ላይ ነው';
  }

  @override
  String get plansFreePrice => 'ነጻ';

  @override
  String plansPerMonth(String price) {
    return '$price / በወር';
  }

  @override
  String get plansSuitsFree =>
      'ፍላጎት ከቀጠሮዎች እምብዛም ለማይበልጥባቸው ቦታዎች፦ ቀድሞ የመጣ ቀድሞ ይስተናገዳል።';

  @override
  String get plansSuitsFair =>
      'ሰዎች ለቀጠሮ ለሚሽቀዳደሙባቸው የተጨናነቁ ቦታዎች፦ ፍትሐዊና ሊረጋገጥ የሚችል ዕጣ ሽቅድድሙንና ቦቶቹን ያስቀራል።';

  @override
  String get plansSuitsSeniority =>
      'አንዳንዶች ደጋግመው ለሚሸነፉባቸው ጥቂት ቀጠሮዎች፦ ረጅም ጊዜ የጠበቁ የተረጋገጠ ተራ ያገኛሉ።';

  @override
  String get plansFeatFifo => 'ቀድሞ የመጣ ቀድሞ ይስተናገዳል';

  @override
  String get plansFeatOneEntry => 'በአንድ መታወቂያ አንድ ምዝገባ';

  @override
  String get plansFeatSlotOwner => 'ቀጠሮው ከባለቤቱ ጋር የተሳሰረ ሲሆን በመስኮት ይረጋገጣል';

  @override
  String get plansFeatReassign => 'የተሰረዙ ቀጠሮዎች በራስ-ሰር እንደገና ይሰጣሉ';

  @override
  String get plansFeatLottery => 'ዕጣ፦ በመክፈቻው ሰከንድ ሽቅድድም የለም';

  @override
  String get plansFeatWeighted => 'ክብደት ያለው ዕጣ (የቅድሚያ ቡድኖች ተጨማሪ ዕድል ያገኛሉ)';

  @override
  String get plansFeatVerifiable => 'ማንም ሊያረጋግጠው የሚችል ዕጣ';

  @override
  String get plansFeatNoSprint => 'ምዝገባ በሚከፈትበት ሰከንድ ሩጫ የለም';

  @override
  String get plansFeatBots => 'ቦቶች እንደማንኛውም ሰው አንድ ምዝገባ ብቻ ያገኛሉ';

  @override
  String get plansFeatSeniority =>
      'የጥበቃ ቅድሚያ ያለው ዕጣ፦ በተከታታይ N ጊዜ ከተሸነፉ በኋላ የተረጋገጠ ቀጠሮ';

  @override
  String get plansFeatNoShow => 'ያልተገኙ ለ14 ቀናት ይታገዳሉ';

  @override
  String get plansCompareTitle => 'ፍትሐዊ ንጽጽር';

  @override
  String get plansRowPrice => 'ለደንበኞች ነጻ ምዝገባ';

  @override
  String get plansRowOneEntry => 'ለአንድ ሰው አንድ ምዝገባ';

  @override
  String get plansRowNoRace => 'ለመጀመሪያው ሰከንድ ሽቅድድም የለም';

  @override
  String get plansRowBots => 'ቦቶች ብልጫ የላቸውም';

  @override
  String get plansRowVerifiable => 'ውጤቱ ሊረጋገጥ ይችላል';

  @override
  String get plansRowPriority => 'የጠበቁትን ይሸልማል';

  @override
  String get plansRowLosers => 'ከተደጋጋሚ ሽንፈት በኋላ የተረጋገጠ ቀጠሮ';

  @override
  String get plansRowNoShow => 'ላልተገኙ ቅጣት';

  @override
  String get plansCompareLegend =>
      '✓ ተካትቷል · ◐ በከፊል (ክብደት ያለው ዕጣ ተጨማሪ ዕድል ይሰጣል እንጂ ዋስትና አይደለም) · ✗ አልተካተተም';

  @override
  String get plansNote =>
      'ደንበኞች ሁልጊዜ በነጻ ይመዘገባሉ። የደንበኝነት ምዝገባዎች በGoogle Play በየወሩ ይታደሳሉ፤ በማንኛውም ጊዜ ሊሰረዙ ይችላሉ።';

  @override
  String get plansTestMode => 'የሙከራ ሁነታ፦ እውነተኛ ክፍያ የለም';

  @override
  String get adminPlanTitle => 'ዕቅድ';

  @override
  String get adminPlanHelp =>
      'ዕቅድዎ አገልግሎቶችዎ የትኞቹን የድልድል ዘዴዎች መጠቀም እንደሚችሉ ይወስናል።';

  @override
  String get adminPlansButton => 'ዕቅዶችና ዋጋዎች';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan ያስፈልጋል';
  }

  @override
  String get adminSeniorTitle => 'የጥበቃ ቅድሚያ';

  @override
  String get adminSeniorAfter => 'ከተረጋገጠ ቀጠሮ በፊት ያሉ ሽንፈቶች';

  @override
  String get adminSeniorAfterHelp =>
      'ይህን ያህል ዕጣ በተከታታይ የተሸነፈ መጀመሪያ ቀጠሮ ያገኛል (2–10)።';

  @override
  String get adminSeniorShare => 'የተረጋገጡ ቀጠሮዎች ከፍተኛ %';

  @override
  String get adminSeniorShareHelp => 'ቀሪዎቹ እንደተለመደው በዕጣ ይሰጣሉ (10–100)።';

  @override
  String get adminSeniorDays => 'ሽንፈቶች ጊዜያቸው የሚያልፍበት ቀናት';

  @override
  String get adminSeniorDaysHelp => 'የቆዩ ሽንፈቶች ከእንግዲህ አይቆጠሩም (7–365)።';

  @override
  String get adminSeniorNoShow =>
      'ቀጠሮአቸውን ያመለጡ ለ14 ቀናት ይታገዳሉ፤ ሠራተኞች ያልተገኙትን በመስኮት ምልክት ያደርጋሉ።';

  @override
  String get adminSeniorNeedsId => 'ሽንፈቶቹ ሰውየውን እንዲከተሉ ለቅድሚያ ያስፈልጋል።';

  @override
  String adminNumberRange(int min, int max) {
    return 'ከ$min እስከ $max ሙሉ ቁጥር ያስገቡ';
  }

  @override
  String get aboutPlansTitle => 'ዕቅዶች';

  @override
  String get aboutPlansBody => 'ድርጅቶች ዕቅድ ይመርጣሉ፤ ደንበኞች ሁልጊዜ በነጻ ይመዘገባሉ።';

  @override
  String get aboutPlanFree => 'ቀድሞ የመጣ ቀድሞ ይስተናገዳል።';

  @override
  String get aboutPlanFair =>
      'በወር፦ ዕጣ፣ ክብደት ያለው ዕጣ፣ ሊረጋገጥ የሚችል ዕጣ፣ ሽቅድድም የለም፣ ቦቶች አንድ ምዝገባ ያገኛሉ።';

  @override
  String get aboutPlanSeniority =>
      'በወር፦ በፍትሐዊ ያለው ሁሉ፣ በተጨማሪም ከተደጋጋሚ ሽንፈት በኋላ የተረጋገጠ ቀጠሮና ያልተገኙትን ማገድ።';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'የጥበቃ ቅድሚያ፦ በተከታታይ $after ዕጣ የተሸነፈ ማንኛውም ሰው በዚህ ጊዜ የተረጋገጠ ቀጠሮ ያገኛል። እስከ $share% የሚሆኑ ቀጠሮዎች ረጅም ጊዜ ለጠበቁ ይሰጣሉ፣ ቀሪዎቹ በዕጣ።';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ዙሮች ጠብቀዋል።',
      one: '1 ዙር ጠብቀዋል።',
      zero: 'እስካሁን በዕጣ አልተሸነፉም።',
    );
    return '$_temp0 በተከታታይ $after ጊዜ ከተሸነፉ በኋላ ቀጠሮዎ የተረጋገጠ ነው።';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n ከ$after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'በዚህ ዙር ለተረጋገጠ ቀጠሮ ብቁ ነዎት (እስከ $share% የሚሆኑ ቀጠሮዎች ረጅም ጊዜ ለጠበቁ ይሰጣሉ)።';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ቅድሚያ · $n ዙሮች ጠብቋል',
      one: 'ቅድሚያ · 1 ዙር ጠብቋል',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'ቅድሚያ የሚል ምልክት ያላቸው ረድፎች መጀመሪያ ይደረደራሉ (ብዙ ሽንፈት ያለው መጀመሪያ)፣ ከዚያ ሌሎቹ ሁሉ በዕጣ ነጥብ። ማረጋገጫው ይህንንም እንደገና ያሰላል።';

  @override
  String get counterMarkNoShow => 'እንዳልተገኘ ምልክት አድርግ';

  @override
  String get counterNoShowTitle => 'እንዳልተገኘ ምልክት ይደረግ?';

  @override
  String get counterNoShowBody =>
      'ይህን ይጠቀሙ ሰውየው ካልመጣ ብቻ ነው። በቅድሚያ ዘዴ ከዚህ አገልግሎት ለ14 ቀናት ይታገዳል።';

  @override
  String get counterNoShowDone => 'እንዳልተገኘ ምልክት ተደርጓል';

  @override
  String get counterNoShowFailed => 'ምልክት የሚደረግበት ተዛማጅ ቀጠሮ የለም';
}
