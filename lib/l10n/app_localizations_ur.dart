// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'منصفانہ قطار';

  @override
  String get notConfigured =>
      'اس بلڈ میں سرور کا پتا نہیں ہے۔\nSUPABASE_URL اور SUPABASE_ANON_KEY کے ساتھ دوبارہ بنائیں۔';

  @override
  String get copy => 'کاپی کریں';

  @override
  String get copied => 'کاپی ہو گیا';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get confirm => 'تصدیق کریں';

  @override
  String get language => 'زبان';

  @override
  String get systemLanguage => 'ڈیوائس کی زبان';

  @override
  String get modeLottery => 'قرعہ اندازی';

  @override
  String get modeWeighted => 'وزنی قرعہ اندازی';

  @override
  String get modeFifo => 'پہلے آئیں، پہلے پائیں';

  @override
  String get modeLotteryHelp =>
      'سب ایک مدت کے دوران رجسٹر کرتے ہیں، پھر قرعہ اندازی ہوتی ہے جس کی کوئی بھی تصدیق کر سکتا ہے۔ رجسٹریشن کا وقت اہم نہیں۔';

  @override
  String get modeWeightedHelp =>
      'قرعہ اندازی جیسا، مگر جو پچھلی ونڈوز میں ہار گئے انہیں زیادہ موقع ملتا ہے (5 گنا تک)۔';

  @override
  String get modeFifoHelp =>
      'جو پہلے رجسٹر کرے اسے پہلی باری ملتی ہے۔ تب موزوں ہے جب سب کے لیے کافی باریاں ہوں۔';

  @override
  String get errNotAllowed => 'آپ کو اس عمل کی اجازت نہیں۔';

  @override
  String get errWindowClosed => 'رجسٹریشن ونڈو بند ہے۔';

  @override
  String get errWindowOpen =>
      'اس سروس کی ایک ونڈو پہلے سے کھلی ہے۔ پہلے اس کی قرعہ اندازی کریں۔';

  @override
  String get errUserNotFound =>
      'اس ای میل والا کوئی صارف نہیں۔ انہیں پہلے ایک بار ایپ میں سائن ان کرنا ہوگا۔';

  @override
  String get errInvalidInput => 'غلط ڈیٹا۔ فیلڈز چیک کریں۔';

  @override
  String get errSignIn => 'پہلے سائن ان کریں۔';

  @override
  String get errSlugTaken =>
      'یہ ادارہ کوڈ پہلے سے لیا جا چکا ہے۔ کوئی اور چنیں۔';

  @override
  String get errSlugFormat =>
      'کوڈ: چھوٹے انگریزی حروف، ہندسے اور ہائفن، 3 سے 30 حروف۔';

  @override
  String get errLogin => 'ای میل یا پاس ورڈ غلط ہے۔';

  @override
  String get errOffline => 'انٹرنیٹ کنکشن نہیں ہے۔';

  @override
  String errGeneric(String details) {
    return 'کچھ غلط ہو گیا: $details';
  }

  @override
  String get modeSeniority => 'انتظار کی سینیارٹی کے ساتھ قرعہ اندازی';

  @override
  String get modeSeniorityHelp =>
      'قرعہ اندازی، مگر جو لگاتار کئی بار ہارا ہو اسے اگلی بار یقینی باری ملتی ہے۔ کوئی ہمیشہ انتظار نہیں کرتا۔';

  @override
  String get errPlanRequired =>
      'یہ تقسیم کا طریقہ آپ کے ادارے کے پلان میں شامل نہیں۔ پہلے پلان اپ گریڈ کریں۔';

  @override
  String get errNoShowPenalty =>
      'آپ اپنی پچھلی باری پر نہیں آئے، اس لیے کچھ دن اس سروس کے لیے رجسٹر نہیں کر سکتے۔';

  @override
  String get errIdRequired =>
      'سینیارٹی موڈ کے لیے شناختی فیلڈ (مثلاً شناختی کارڈ نمبر) ضروری ہے تاکہ ہر شخص ایک بار گنا جائے۔';

  @override
  String get errPlanLimit =>
      'آپ اپنے پلان کی حد تک پہنچ گئے ہیں۔ مزید شامل کرنے کے لیے پلان اپ گریڈ کریں۔';

  @override
  String get plansNameBusiness => 'کاروباری';

  @override
  String get plansSuitsBusiness =>
      'بڑے مراکز کے لیے جو ہر ماہ ہزاروں صارفین کو خدمت دیتے ہیں۔';

  @override
  String plansMonthly(String n) {
    return 'ماہانہ $n رجسٹریشن تک';
  }

  @override
  String get plansMonthlyUnlimited => 'لامحدود رجسٹریشن';

  @override
  String get plansVolumeNote =>
      'قیمت آپ کے سائز کے ساتھ بڑھتی ہے: جب صارفین آپ کے پلان سے زیادہ ہوں تو آپ اگلے پلان پر چلے جاتے ہیں۔ کسی صارف کو کبھی واپس نہیں کیا جاتا۔';

  @override
  String usageOf(String used, String limit) {
    return 'اس ماہ: $limit میں سے $used رجسٹریشن';
  }

  @override
  String usageUnlimited(String used) {
    return 'اس ماہ: $used رجسٹریشن';
  }

  @override
  String get usageNear =>
      'آپ نے اس ماہ اپنے پلان کا زیادہ تر حصہ استعمال کر لیا ہے۔ ونڈوز کھولتے رہنے کے لیے پلان اپ گریڈ کریں۔';

  @override
  String usageGrace(String date) {
    return 'آپ پلان کی حد سے آگے نکل گئے ہیں۔ صارفین اب بھی رجسٹر ہو سکتے ہیں، اور آپ $date تک نئی ونڈوز کھول سکتے ہیں۔ اس کے بعد پلان اپ گریڈ کریں۔';
  }

  @override
  String get usageBlocked =>
      'آپ پلان کی حد سے آگے نکل گئے ہیں۔ نئی ونڈوز کھولنے کے لیے پلان اپ گریڈ کریں۔ کھلی ونڈوز اور بکنگز متاثر نہیں ہوتیں۔';

  @override
  String get errStoreUnavailable =>
      'اس ڈیوائس پر Google Play دستیاب نہیں ہے۔ Google Play انسٹال یا اپ ڈیٹ کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get homeNavEntries => 'بکنگز';

  @override
  String get homeNavOrgs => 'ادارے';

  @override
  String get homeNavAbout => 'تعارف';

  @override
  String get aboutDeleteAccount => 'میرا اکاؤنٹ حذف کریں';

  @override
  String get aboutDeleteTitle => 'اکاؤنٹ حذف کریں؟';

  @override
  String get aboutDeleteBody =>
      'آپ کا اکاؤنٹ اور رجسٹریشنز ہمیشہ کے لیے حذف ہو جائیں گی، اور ہر وہ ادارہ بھی جس کے آپ واحد منتظم ہیں۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String get authTagline =>
      'دوڑ اور دلالوں کے بغیر اپائنٹمنٹس، ہر اس ادارے کے لیے جو گاہکوں کو وقت دیتا ہے۔';

  @override
  String get authConfirmSent =>
      'ہم نے آپ کی ای میل پر تصدیقی لنک بھیجا ہے۔ اسے اسی فون پر کھولیں اور ایپ آپ کو سائن ان کر دے گی۔';

  @override
  String get authEmail => 'ای میل';

  @override
  String get authEmailInvalid => 'غلط ای میل';

  @override
  String get authPassword => 'پاس ورڈ';

  @override
  String authPasswordShort(int count) {
    return 'کم از کم $count حروف';
  }

  @override
  String get authSignUp => 'اکاؤنٹ بنائیں';

  @override
  String get authSignIn => 'سائن ان';

  @override
  String get authHaveAccount => 'میرا اکاؤنٹ ہے: سائن ان';

  @override
  String get authNoAccount => 'ابھی اکاؤنٹ نہیں: بنائیں';

  @override
  String get homeTabExplore => 'تلاش';

  @override
  String get homeTabEntries => 'میری بکنگز';

  @override
  String get homeTabOrgs => 'میرے ادارے';

  @override
  String get homeTabAbout => 'تعارف';

  @override
  String get homeExploreTitle => 'ادارہ تلاش کریں';

  @override
  String get homeExploreHero =>
      'خوش آمدید! ادارے کا کوڈ درج کریں تاکہ اس کی سروسز دیکھیں اور رجسٹر کریں۔';

  @override
  String get homeEnterCode => 'ادارے کا کوڈ درج کریں';

  @override
  String get homeEnterCodeHelp =>
      'ادارہ آپ کو clinic-sami جیسا کوڈ یا اسکین کرنے کے لیے QR کوڈ دیتا ہے۔';

  @override
  String get homeOpen => 'کھولیں';

  @override
  String get homeExploreNote =>
      'ہر ادارے کے لیے عام ایپ، سب سے زیادہ مفید جب مانگ دستیاب باریوں سے زیادہ ہو۔ تفصیل \"تعارف\" میں۔';

  @override
  String get homeEntriesHero =>
      'ہر اپائنٹمنٹ جس کے لیے آپ نے رجسٹر کیا، اور اس کا نتیجہ۔';

  @override
  String get homeEntriesEmpty =>
      'آپ نے ابھی کسی اپائنٹمنٹ کے لیے رجسٹر نہیں کیا۔';

  @override
  String get homeStatusCancelled => 'منسوخ';

  @override
  String homeStatusRegistered(String time) {
    return 'رجسٹرڈ · قرعہ اندازی $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'آپ کی اپائنٹمنٹ: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'انتظار کی فہرست · آپ کا نمبر $rank';
  }

  @override
  String get homeOrgsHero =>
      'وہ ادارے جن کا آپ انتظام کرتے ہیں یا جہاں کام کرتے ہیں۔';

  @override
  String get homeRoleAdmin => 'منتظم';

  @override
  String get homeRoleStaff => 'عملہ';

  @override
  String get homeOrgsEmpty =>
      'آپ کسی ادارے کا انتظام نہیں کرتے۔ اگر آپ گاہکوں کو اپائنٹمنٹ دیتے ہیں تو اپنا ادارہ بنائیں۔';

  @override
  String get homeCreateOrg => 'نیا ادارہ بنائیں';

  @override
  String get aboutHero => 'منصفانہ اپائنٹمنٹس: نہ دوڑ، نہ بوٹس، نہ دلال۔';

  @override
  String get aboutWhoTitle => 'یہ ایپ کس کے لیے ہے؟';

  @override
  String get aboutWhoBody =>
      'ہر وہ ادارہ جو گاہکوں کو اپائنٹمنٹ دیتا ہے: کلینک، یونیورسٹی، تربیتی مرکز، دکان، سروس آفس یا سرکاری محکمہ۔';

  @override
  String get aboutWhereTitle => 'یہ سب سے زیادہ کہاں مدد کرتی ہے؟';

  @override
  String get aboutWhereBody =>
      'جب مانگ دستیاب باریوں سے زیادہ ہو تو لوگ پہلے سیکنڈ میں دوڑتے ہیں، بوٹس باریاں ہتھیا لیتے ہیں اور دلال انہیں دوبارہ بیچتے ہیں:';

  @override
  String get aboutWhereList =>
      '• ایسا ڈاکٹر جس کی بکنگ مہینوں تک بھری ہو\n• محدود نشستوں والے کورس میں داخلہ\n• کسی پروڈکٹ کا محدود اجرا\n• بھیڑ والی سرکاری سروس';

  @override
  String get aboutWhenNotTitle => 'آپ کو اس کی ضرورت کب نہیں؟';

  @override
  String get aboutWhenNotBody =>
      'اگر آپ کی باریاں سب کے لیے کافی ہیں تو کوئی بھی عام بکنگ ایپ کافی ہے۔ آپ یہاں \"پہلے آئیں، پہلے پائیں\" بھی چن سکتے ہیں اور یہ عام بکنگ کی طرح کام کرے گی۔';

  @override
  String get aboutHowTitle => 'یہ کیسے کام کرتی ہے؟';

  @override
  String get aboutHowBody =>
      '1. ادارہ رجسٹریشن ونڈو کھولتا ہے اور رجسٹریشن شروع ہونے سے پہلے ایک خفیہ نمبر کا فنگر پرنٹ شائع کرتا ہے۔\n2. ہر شخص ونڈو کے دوران کسی بھی وقت ایک بار رجسٹر کرتا ہے۔ تیزی سے کوئی فائدہ نہیں۔\n3. بند ہونے کے بعد قرعہ اندازی ہوتی ہے اور راز ظاہر کر دیا جاتا ہے، تاکہ کوئی بھی اپنے فون پر حساب دہرا کر وہی نتیجہ حاصل کر سکے۔\n4. اپائنٹمنٹ اپنے مالک کی ہوتی ہے اور منتقل نہیں ہو سکتی۔ منسوخ ہونے پر یہ خود بخود قطار میں اگلے شخص کو مل جاتی ہے۔';

  @override
  String get aboutFairTitle =>
      'پہلے آئیں پہلے پائیں کیوں نہیں؟ کیا قرعہ اندازی منصفانہ ہے؟';

  @override
  String get aboutFairBody =>
      '• جب باریاں درخواست دہندگان سے کم ہوں تو \"پہلے آئیں\" بوٹس، تیز انٹرنیٹ اور اُن دلالوں کو فائدہ دیتا ہے جو پہلے سیکنڈ میں ساری باریاں لے کر دوبارہ بیچتے ہیں۔\n• قرعہ اندازی میں آخری تاریخ سے پہلے رجسٹر کرنے والے ہر شخص کا موقع بالکل برابر ہے۔ جلدی رجسٹر کرنے سے کچھ نہیں ملتا اور دیر سے کچھ نہیں جاتا؛ آخری تاریخ عوامی ہے۔\n• وزنی موڈ میں پہلے ہارنے والوں کو اضافی مواقع ملتے ہیں، 5 گنا تک۔\n• کوئی بھی خود قرعہ اندازی کی تصدیق کر سکتا ہے۔\n• اگر سب کے لیے کافی باریاں ہوں تو ادارہ \"پہلے آئیں، پہلے پائیں\" چن سکتا ہے۔';

  @override
  String get aboutSignOut => 'سائن آؤٹ';

  @override
  String get orgTitle => 'ادارہ';

  @override
  String get orgNotFound => 'اس کوڈ کا کوئی ادارہ نہیں۔';

  @override
  String get orgYouAdmin => 'آپ اس ادارے کے منتظم ہیں';

  @override
  String get orgYouStaff => 'آپ اس ادارے میں کام کرتے ہیں';

  @override
  String get orgManage => 'ادارے اور سروسز کا انتظام';

  @override
  String get orgNoServices => 'ابھی کوئی سروس نہیں۔';

  @override
  String get orgNoWindow => 'ابھی کوئی رجسٹریشن ونڈو نہیں';

  @override
  String orgDrawn(String slots) {
    return 'قرعہ اندازی ہو گئی · $slots باریاں';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'رجسٹریشن $time تک کھلی · $slots باریاں · $count رجسٹرڈ';
  }

  @override
  String get orgClosed => 'رجسٹریشن ختم · قرعہ اندازی کا انتظار';

  @override
  String get orgOpen => 'کھلی';

  @override
  String get orgClosedChip => 'بند';

  @override
  String get winTitle => 'اپائنٹمنٹس';

  @override
  String get winDrawn => 'قرعہ اندازی ہو گئی';

  @override
  String get winOpen => 'رجسٹریشن کھلی ہے';

  @override
  String get winClosed => 'رجسٹریشن بند ہے';

  @override
  String winClosesAt(String time) {
    return 'رجسٹریشن بند ہوگی: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'رجسٹریشن بند ہوئی: $time';
  }

  @override
  String get winCommitLabel =>
      'خفیہ نمبر کا فنگر پرنٹ، رجسٹریشن سے پہلے شائع شدہ';

  @override
  String get winCloseAndAssign => 'رجسٹریشن بند کریں اور باریاں تقسیم کریں';

  @override
  String get winCloseAndDraw => 'رجسٹریشن بند کریں اور قرعہ اندازی کریں';

  @override
  String get winDrawConfirmTitle => 'قرعہ اندازی کریں؟';

  @override
  String get winDrawConfirmBody =>
      'رجسٹریشن فوراً بند ہو جائے گی۔ اسے واپس نہیں کیا جا سکتا۔';

  @override
  String get winDrawDone => 'قرعہ اندازی مکمل';

  @override
  String get winCounterCheck => 'کاؤنٹر پر جانچ';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'یہ اکاؤنٹ یا $idLabel پہلے سے رجسٹرڈ ہے۔ ایک شخص، ایک رجسٹریشن۔';
  }

  @override
  String get winIdentifier => 'شناخت';

  @override
  String get winClosedNotRegistered =>
      'رجسٹریشن بند ہے۔ آپ نے اس ونڈو میں رجسٹر نہیں کیا۔';

  @override
  String get winRegisterOnce => 'ایک بار رجسٹر کریں';

  @override
  String get winNoRush =>
      'جلدی کی ضرورت نہیں: پہلا رجسٹر کرنے والا آخری کے برابر ہے۔';

  @override
  String get winFullName => 'پورا نام';

  @override
  String get winEnterName => 'اپنا نام درج کریں';

  @override
  String get winIdentHelper =>
      'نمبر کے بجائے خفیہ کردہ فنگر پرنٹ کے طور پر محفوظ ہوتا ہے۔ کاؤنٹر پر آپ سے طلب کیا جائے گا۔';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel درج کریں';
  }

  @override
  String get winRegister => 'رجسٹر کریں';

  @override
  String get winYouCancelled => 'آپ نے اس ونڈو میں اپنی رجسٹریشن منسوخ کر دی۔';

  @override
  String get winCancelConfirmTitle => 'رجسٹریشن منسوخ کریں؟';

  @override
  String get winCancelLoseSlot =>
      'آپ کی باری قطار میں اگلے شخص کو چلی جائے گی اور واپس نہیں ملے گی۔';

  @override
  String get winCancelNoDraw => 'آپ قرعہ اندازی میں شامل نہیں ہوں گے۔';

  @override
  String get winCancelled => 'منسوخ';

  @override
  String get winCancelMine => 'میری رجسٹریشن منسوخ کریں';

  @override
  String get winYouAreRegistered => 'آپ رجسٹرڈ ہیں';

  @override
  String winDrawAfter(String time) {
    return 'قرعہ اندازی $time کے بعد ہوگی۔ نتیجہ دیکھنے کے لیے تب واپس آئیں۔';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کے پاس $count مواقع ہیں کیونکہ آپ پچھلی ونڈوز میں نہیں جیتے۔',
      one: 'آپ کے پاس 1 موقع ہے',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'آپ انتظار کی فہرست میں ہیں';

  @override
  String winWaitlistRank(int rank) {
    return 'آپ کا نمبر $rank ہے۔ اگر آپ سے آگے کوئی منسوخ کرے تو اس کی باری خود بخود آپ کو مل جائے گی۔';
  }

  @override
  String get winYouGotSlot => 'آپ کی اپائنٹمنٹ ہے';

  @override
  String get winShowCode =>
      'یہ کوڈ کاؤنٹر پر دکھائیں۔ یہ کسی اور کو منتقل نہیں ہو سکتا۔';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'یہ کوڈ اپنے $idLabel کے ساتھ کاؤنٹر پر دکھائیں۔ یہ کسی اور کو منتقل نہیں ہو سکتا۔';
  }

  @override
  String get winStatAttempts => 'بھیجی گئی درخواستیں';

  @override
  String get winStatRegistered => 'رجسٹرڈ';

  @override
  String get winStatRejected => 'مسترد شدہ دہرائی';

  @override
  String get winStatSlots => 'دستیاب باریاں';

  @override
  String get winBoardTitle => 'عوامی نتیجہ';

  @override
  String get winBoardHint =>
      'کسی کی اپائنٹمنٹ منسوخ کرنے کے لیے اس کے نام کو دبائے رکھیں (مثلاً غیر حاضری)۔';

  @override
  String get winBoardEmpty => 'کسی نے رجسٹر نہیں کیا۔';

  @override
  String get winStatusCancelled => 'منسوخ';

  @override
  String get winStatusWaitlist => 'انتظار کی فہرست';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مواقع',
      one: '1 موقع',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'آپ';

  @override
  String winCancelEntryTitle(String name) {
    return '$name کی اپائنٹمنٹ منسوخ کریں؟';
  }

  @override
  String get winCancelEntryBody => 'یہ قطار میں اگلے شخص کو مل جائے گی۔';

  @override
  String get winVerifyBadCommit =>
      'خفیہ نمبر رجسٹریشن سے پہلے شائع شدہ فنگر پرنٹ سے میل نہیں کھاتا۔';

  @override
  String get winVerifyOk =>
      'خفیہ نمبر فنگر پرنٹ سے میل کھاتا ہے، اور آپ کے فون پر نکالی گئی ترتیب شائع شدہ ترتیب سے بالکل مطابق ہے۔';

  @override
  String get winVerifyBadOrder =>
      'خفیہ نمبر درست ہے، مگر شائع شدہ ترتیب حساب سے میل نہیں کھاتی!';

  @override
  String get winVerifyTitle => 'کسی پر بھروسا نہ کریں: خود تصدیق کریں';

  @override
  String get winVerifyBody =>
      'یہ قرعہ اندازی کے بعد ظاہر کیا گیا خفیہ نمبر ہے۔ آپ کا فون سرور سے پوچھے بغیر اس سے ترتیب نکالتا ہے۔';

  @override
  String get winVerifyButton => 'میرے فون پر دوبارہ حساب کریں';

  @override
  String get counterTitle => 'کاؤنٹر پر جانچ';

  @override
  String get counterCode => 'اپائنٹمنٹ کوڈ';

  @override
  String counterShownIdent(String idLabel) {
    return 'دکھایا گیا $idLabel';
  }

  @override
  String get counterCheck => 'جانچیں';

  @override
  String get counterValid => 'درست اپائنٹمنٹ';

  @override
  String get counterNoMatch =>
      'میل نہیں کھاتا: کوڈ غلط ہے، منسوخ ہے، یا اس شخص کا نہیں۔';

  @override
  String get adminNewOrg => 'نیا ادارہ';

  @override
  String get adminNewOrgIntro =>
      'یہ ایپ ہر اس ادارے کے لیے ہے جو اپائنٹمنٹس دیتا ہے۔ یہ سب سے زیادہ تب مدد کرتی ہے جب آپ کی باریوں کی مانگ آپ کی گنجائش سے زیادہ ہو: قرعہ اندازی دوڑ، بوٹ بکنگ اور باریوں کی دوبارہ فروخت ختم کر دیتی ہے۔';

  @override
  String get adminOrgDetails => 'ادارے کی تفصیلات';

  @override
  String get adminOrgName => 'ادارے کا نام';

  @override
  String get adminOrgNameHint => 'ڈاکٹر سامی کا کلینک';

  @override
  String get adminEnterName => 'نام درج کریں';

  @override
  String get adminShareCode => 'شیئر کوڈ';

  @override
  String get adminShareCodeHelper => 'گاہک یہ کوڈ ٹائپ کرتے ہیں';

  @override
  String get adminSlugInvalid => 'چھوٹے انگریزی حروف، ہندسے اور ہائفن (3–30)';

  @override
  String get adminShortDescOptional => 'مختصر تفصیل (اختیاری)';

  @override
  String get adminCreate => 'بنائیں';

  @override
  String get adminShareTitle => 'اپنا ادارہ گاہکوں کے ساتھ شیئر کریں';

  @override
  String get adminShareHint =>
      'گاہک یہ کوڈ \"ادارہ تلاش کریں\" میں ٹائپ کرتے ہیں۔';

  @override
  String get adminServices => 'سروسز';

  @override
  String get adminNoServices => 'ابھی کوئی سروس نہیں';

  @override
  String get adminEdit => 'ترمیم';

  @override
  String get adminOpenWindowTooltip => 'رجسٹریشن ونڈو کھولیں';

  @override
  String get adminAddService => 'سروس شامل کریں';

  @override
  String get adminTeam => 'ٹیم';

  @override
  String get adminTeamHelp =>
      'عملہ کاؤنٹر پر اپائنٹمنٹس جانچتا ہے اور غیر حاضر لوگوں کی منسوخی کرتا ہے۔ منتظمین سب کچھ سنبھالتے ہیں۔ شامل کیے جانے سے پہلے اس شخص کو ایک بار ایپ میں سائن ان کرنا ہوگا۔';

  @override
  String get adminEmail => 'ای میل';

  @override
  String get adminRoleStaff => 'عملہ';

  @override
  String get adminRoleAdmin => 'منتظم';

  @override
  String get adminRoleCustomer => 'گاہک';

  @override
  String get adminAdded => 'شامل ہو گیا';

  @override
  String get adminAdd => 'شامل کریں';

  @override
  String get adminNewService => 'نئی سروس';

  @override
  String get adminEditService => 'سروس میں ترمیم';

  @override
  String get adminServiceDetails => 'سروس کی تفصیلات';

  @override
  String get adminServiceName => 'سروس کا نام';

  @override
  String get adminServiceNameHint => 'پہلا معائنہ';

  @override
  String get adminBranchOptional => 'شاخ یا مقام (اختیاری)';

  @override
  String get adminDescOptional => 'تفصیل (اختیاری)';

  @override
  String get adminAllocationMode => 'باریاں کیسے تقسیم ہوں';

  @override
  String get adminPreventDuplicates => 'دہری رجسٹریشن روکیں';

  @override
  String get adminPreventDuplicatesHelp =>
      'ہمیشہ: ہر اکاؤنٹ کی ایک رجسٹریشن۔ آپ ایسا نمبر بھی لازمی کر سکتے ہیں جو کاؤنٹر پر جانچا جائے، تاکہ ایک شخص کئی اکاؤنٹس سے رجسٹر نہ کر سکے۔';

  @override
  String get adminRequireId => 'گاہک سے شناختی نمبر طلب کریں';

  @override
  String get adminFieldName => 'فیلڈ کا نام';

  @override
  String get adminFieldNameHint =>
      'شناختی کارڈ نمبر، فائل نمبر، طالب علم نمبر…';

  @override
  String get adminEnterFieldName => 'فیلڈ کا نام درج کریں';

  @override
  String get adminSave => 'محفوظ کریں';

  @override
  String get adminSaved => 'محفوظ ہو گیا';

  @override
  String adminWindowTitle(String name) {
    return 'ونڈو: $name';
  }

  @override
  String get adminWhenCloses => 'رجسٹریشن کب بند ہوگی؟';

  @override
  String get adminFifoCloseHint =>
      'آپ ونڈو کے صفحے سے باریاں پہلے بھی تقسیم کر سکتے ہیں۔';

  @override
  String get adminLotteryCloseHint =>
      'پھر ونڈو کے صفحے پر \"قرعہ اندازی کریں\" دبائیں۔ آپ اسے پہلے بھی کر سکتے ہیں۔';

  @override
  String get adminSlotsToHandOut => 'تقسیم کی جانے والی باریاں';

  @override
  String adminFromDay(String date) {
    return '$date سے';
  }

  @override
  String get adminDaysCount => 'دنوں کی تعداد';

  @override
  String adminFromTime(String time) {
    return '$time سے';
  }

  @override
  String adminToTime(String time) {
    return '$time تک';
  }

  @override
  String get adminSlotLength => 'باری کا دورانیہ';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'کل: $count باریاں',
      one: 'کل: 1 باری',
      zero: 'کوئی باری نہیں',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'پہلی باری رجسٹریشن بند ہونے کے بعد ہونی چاہیے۔';

  @override
  String adminMaxSlots(int max) {
    return 'ہر ونڈو میں زیادہ سے زیادہ $max باریاں۔';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count مزید';
  }

  @override
  String get adminRegistrationOpened => 'رجسٹریشن کھل گئی';

  @override
  String get adminOpenAndPublish =>
      'رجسٹریشن کھولیں اور راز کا فنگر پرنٹ شائع کریں';

  @override
  String get plansNameFree => 'مفت';

  @override
  String get plansNameFair => 'منصفانہ';

  @override
  String get plansNameSeniority => 'سینیارٹی';

  @override
  String get plansTitle => 'پلان اور قیمتیں';

  @override
  String get plansHero =>
      'پلان کی ادائیگی ادارہ کرتا ہے۔ صارفین ہمیشہ مفت رجسٹر کرتے ہیں۔';

  @override
  String plansCurrentIs(String plan) {
    return 'موجودہ پلان: $plan';
  }

  @override
  String get plansCurrent => 'موجودہ پلان';

  @override
  String get plansUpgrade => 'اپ گریڈ کریں';

  @override
  String get plansChoose => 'منتخب کریں';

  @override
  String plansUpgraded(String plan) {
    return 'آپ کا ادارہ اب $plan پلان پر ہے';
  }

  @override
  String get plansFreePrice => 'مفت';

  @override
  String plansPerMonth(String price) {
    return '$price / ماہ';
  }

  @override
  String get plansSuitsFree =>
      'ان جگہوں کے لیے جہاں مانگ شاذ ہی باریوں سے زیادہ ہوتی ہے: پہلے آئیں، پہلے پائیں۔';

  @override
  String get plansSuitsFair =>
      'مصروف جگہوں کے لیے جہاں لوگ باریوں کے لیے دوڑتے ہیں: منصفانہ، قابلِ جانچ قرعہ اندازی دوڑ اور بوٹس دونوں کو ختم کرتی ہے۔';

  @override
  String get plansSuitsSeniority =>
      'کم باریوں کے لیے جہاں کچھ لوگ مسلسل ہارتے ہیں: سب سے زیادہ انتظار کرنے والوں کو یقینی باری ملتی ہے۔';

  @override
  String get plansFeatFifo => 'پہلے آئیں، پہلے پائیں';

  @override
  String get plansFeatOneEntry => 'ہر شناخت پر ایک اندراج';

  @override
  String get plansFeatSlotOwner =>
      'باری اپنے مالک سے منسلک، کاؤنٹر پر جانچی جاتی ہے';

  @override
  String get plansFeatReassign =>
      'منسوخ شدہ باریاں خودکار طور پر دوبارہ دی جاتی ہیں';

  @override
  String get plansFeatLottery => 'قرعہ اندازی: کھلنے کے سیکنڈ پر کوئی دوڑ نہیں';

  @override
  String get plansFeatWeighted =>
      'وزنی قرعہ اندازی (ترجیحی گروپوں کو زیادہ مواقع)';

  @override
  String get plansFeatVerifiable =>
      'قابلِ جانچ قرعہ اندازی جسے کوئی بھی جانچ سکے';

  @override
  String get plansFeatNoSprint =>
      'رجسٹریشن کھلنے کے سیکنڈ پر کوئی بھاگ دوڑ نہیں';

  @override
  String get plansFeatBots => 'بوٹس کو بھی سب کی طرح صرف ایک اندراج';

  @override
  String get plansFeatSeniority =>
      'انتظار کی سینیارٹی کے ساتھ قرعہ اندازی: لگاتار N بار ہارنے کے بعد یقینی باری';

  @override
  String get plansFeatNoShow => 'غیر حاضر افراد 14 دن کے لیے بلاک';

  @override
  String get plansCompareTitle => 'منصفانہ موازنہ';

  @override
  String get plansRowPrice => 'صارفین کے لیے مفت رجسٹریشن';

  @override
  String get plansRowOneEntry => 'ہر شخص کا ایک اندراج';

  @override
  String get plansRowNoRace => 'پہلے سیکنڈ کی کوئی دوڑ نہیں';

  @override
  String get plansRowBots => 'بوٹس کو کوئی برتری نہیں';

  @override
  String get plansRowVerifiable => 'نتیجہ جانچا جا سکتا ہے';

  @override
  String get plansRowPriority => 'انتظار کرنے والوں کو انعام';

  @override
  String get plansRowLosers => 'بار بار ہارنے کے بعد یقینی باری';

  @override
  String get plansRowNoShow => 'غیر حاضری پر سزا';

  @override
  String get plansCompareLegend =>
      '✓ شامل · ◐ جزوی (وزنی قرعہ اندازی زیادہ مواقع دیتی ہے، ضمانت نہیں) · ✗ شامل نہیں';

  @override
  String get plansNote =>
      'صارفین ہمیشہ مفت رجسٹر کرتے ہیں۔ سبسکرپشنز Google Play کے ذریعے ہر ماہ تجدید ہوتی ہیں اور کسی بھی وقت منسوخ کی جا سکتی ہیں۔';

  @override
  String get plansTestMode => 'ٹیسٹ موڈ: کوئی حقیقی ادائیگی نہیں';

  @override
  String get adminPlanTitle => 'پلان';

  @override
  String get adminPlanHelp =>
      'آپ کا پلان طے کرتا ہے کہ آپ کی سروسز کون سے تقسیم کے طریقے استعمال کر سکتی ہیں۔';

  @override
  String get adminPlansButton => 'پلان اور قیمتیں';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan درکار';
  }

  @override
  String get adminSeniorTitle => 'انتظار کی سینیارٹی';

  @override
  String get adminSeniorAfter => 'یقینی باری سے پہلے ہاریں';

  @override
  String get adminSeniorAfterHelp =>
      'جو لگاتار اتنی قرعہ اندازیاں ہارا ہو اسے پہلے باری ملتی ہے (2–10)۔';

  @override
  String get adminSeniorShare => 'یقینی باریوں کا زیادہ سے زیادہ %';

  @override
  String get adminSeniorShareHelp =>
      'باقی معمول کے مطابق قرعہ اندازی سے (10–100)۔';

  @override
  String get adminSeniorDays => 'ہاروں کے ختم ہونے تک دن';

  @override
  String get adminSeniorDaysHelp => 'پرانی ہاریں مزید شمار نہیں ہوتیں (7–365)۔';

  @override
  String get adminSeniorNoShow =>
      'جو اپنی باری پر نہ آئیں وہ 14 دن کے لیے بلاک ہوتے ہیں؛ عملہ کاؤنٹر پر غیر حاضری درج کرتا ہے۔';

  @override
  String get adminSeniorNeedsId =>
      'سینیارٹی کے لیے ضروری، تاکہ ہاریں اسی شخص کے ساتھ رہیں۔';

  @override
  String adminNumberRange(int min, int max) {
    return '$min سے $max تک کوئی پورا عدد درج کریں';
  }

  @override
  String get aboutPlansTitle => 'پلان';

  @override
  String get aboutPlansBody =>
      'ادارے پلان چنتے ہیں؛ صارفین ہمیشہ مفت رجسٹر کرتے ہیں۔';

  @override
  String get aboutPlanFree => 'پہلے آئیں، پہلے پائیں۔';

  @override
  String get aboutPlanFair =>
      'فی ماہ: قرعہ اندازی، وزنی قرعہ اندازی، قابلِ جانچ قرعہ اندازی، کوئی دوڑ نہیں، بوٹس کا ایک اندراج۔';

  @override
  String get aboutPlanSeniority =>
      'فی ماہ: منصفانہ پلان کی ہر چیز، ساتھ میں بار بار ہارنے کے بعد یقینی باری اور غیر حاضری پر بلاک۔';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'انتظار کی سینیارٹی: جو لگاتار $after قرعہ اندازیاں ہارا ہو اسے اس بار یقینی باری ملتی ہے۔ $share% تک باریاں سب سے زیادہ انتظار کرنے والوں کو، باقی قرعہ اندازی سے۔';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'آپ نے $n راؤنڈ انتظار کیا ہے۔',
      one: 'آپ نے $n راؤنڈ انتظار کیا ہے۔',
      zero: 'آپ ابھی تک کوئی قرعہ اندازی نہیں ہارے۔',
    );
    return '$_temp0 لگاتار $after بار ہارنے کے بعد آپ کی باری یقینی ہے۔';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$after میں سے $n';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'اس راؤنڈ میں آپ یقینی باری کے اہل ہیں ($share% تک باریاں سب سے زیادہ انتظار کرنے والوں کو جاتی ہیں)۔';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سینیارٹی · $n راؤنڈ انتظار',
      one: 'سینیارٹی · $n راؤنڈ انتظار',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'سینیارٹی والی قطاریں پہلے آتی ہیں (سب سے زیادہ ہارنے والے پہلے)، پھر باقی سب قرعہ اندازی اسکور کے مطابق۔ جانچ یہ بھی دوبارہ حساب کرتی ہے۔';

  @override
  String get counterMarkNoShow => 'غیر حاضر درج کریں';

  @override
  String get counterNoShowTitle => 'غیر حاضر درج کریں؟';

  @override
  String get counterNoShowBody =>
      'یہ صرف تب استعمال کریں جب شخص نہ آیا ہو۔ سینیارٹی موڈ میں اسے 14 دن کے لیے اس سروس سے بلاک کر دیا جائے گا۔';

  @override
  String get counterNoShowDone => 'غیر حاضر درج کر دیا گیا';

  @override
  String get counterNoShowFailed => 'درج کرنے کے لیے کوئی مماثل باری نہیں';
}
