// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'صف منصفانه';

  @override
  String get notConfigured =>
      'این نسخه نشانی سرور ندارد.\nبا SUPABASE_URL و SUPABASE_ANON_KEY دوباره بسازید.';

  @override
  String get copy => 'کپی';

  @override
  String get copied => 'کپی شد';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get cancel => 'لغو';

  @override
  String get confirm => 'تأیید';

  @override
  String get language => 'زبان';

  @override
  String get systemLanguage => 'زبان دستگاه';

  @override
  String get modeLottery => 'قرعه‌کشی';

  @override
  String get modeWeighted => 'قرعه‌کشی وزن‌دار';

  @override
  String get modeFifo => 'به ترتیب ثبت‌نام';

  @override
  String get modeLotteryHelp =>
      'همه در یک بازه ثبت‌نام می‌کنند، سپس قرعه‌کشی‌ای انجام می‌شود که هر کسی می‌تواند بررسی‌اش کند. زمان ثبت‌نام اهمیتی ندارد.';

  @override
  String get modeWeightedHelp =>
      'مانند قرعه‌کشی، اما کسانی که در بازه‌های قبلی برنده نشده‌اند شانس بیشتری دارند (تا ۵ برابر).';

  @override
  String get modeFifoHelp =>
      'هر کس زودتر ثبت‌نام کند، اولین نوبت را می‌گیرد. مناسب وقتی است که نوبت برای همه کافی باشد.';

  @override
  String get errNotAllowed => 'اجازهٔ این کار را ندارید.';

  @override
  String get errWindowClosed => 'بازهٔ ثبت‌نام بسته است.';

  @override
  String get errWindowOpen =>
      'این خدمت از قبل یک بازهٔ باز دارد. ابتدا قرعه‌کشی آن را انجام دهید.';

  @override
  String get errUserNotFound =>
      'کاربری با این ایمیل نیست. او باید ابتدا یک بار وارد برنامه شود.';

  @override
  String get errInvalidInput => 'داده نامعتبر است. فیلدها را بررسی کنید.';

  @override
  String get errSignIn => 'ابتدا وارد شوید.';

  @override
  String get errSlugTaken =>
      'این کد سازمان گرفته شده است. کد دیگری انتخاب کنید.';

  @override
  String get errSlugFormat =>
      'کد: حروف کوچک انگلیسی، عدد و خط تیره، از ۳ تا ۳۰ نویسه.';

  @override
  String get errLogin => 'ایمیل یا رمز عبور اشتباه است.';

  @override
  String get errOffline => 'اتصال اینترنت برقرار نیست.';

  @override
  String errGeneric(String details) {
    return 'مشکلی پیش آمد: $details';
  }

  @override
  String get modeSeniority => 'قرعه‌کشی با سابقهٔ انتظار';

  @override
  String get modeSeniorityHelp =>
      'قرعه‌کشی است، اما هر کس چند بار پشت سر هم باخته باشد، دفعهٔ بعد نوبت تضمینی می‌گیرد. هیچ‌کس تا ابد منتظر نمی‌ماند.';

  @override
  String get errPlanRequired =>
      'این روش تخصیص در طرح سازمان شما نیست. ابتدا طرح را ارتقا دهید.';

  @override
  String get errNoShowPenalty =>
      'شما در آخرین نوبت خود حاضر نشدید، بنابراین تا چند روز نمی‌توانید برای این خدمت ثبت‌نام کنید.';

  @override
  String get errIdRequired =>
      'حالت سابقه به یک فیلد شناسه (مثلاً کد ملی) نیاز دارد تا هر نفر فقط یک بار شمرده شود.';

  @override
  String get errPlanLimit =>
      'به سقف طرح خود رسیده‌اید. برای افزودن بیشتر، طرح را ارتقا دهید.';

  @override
  String get plansNameBusiness => 'سازمانی';

  @override
  String get plansSuitsBusiness =>
      'برای مراکز بزرگی که هر ماه به هزاران مشتری خدمت می‌دهند.';

  @override
  String plansMonthly(String n) {
    return 'تا $n ثبت‌نام در ماه';
  }

  @override
  String get plansMonthlyUnlimited => 'ثبت‌نام نامحدود';

  @override
  String get plansVolumeNote =>
      'قیمت با اندازهٔ شما تغییر می‌کند: وقتی مشتریان از طرح شما بیشتر شوند، به طرح بعدی می‌روید. هیچ مشتری‌ای رد نمی‌شود.';

  @override
  String usageOf(String used, String limit) {
    return 'این ماه: $used از $limit ثبت‌نام';
  }

  @override
  String usageUnlimited(String used) {
    return 'این ماه: $used ثبت‌نام';
  }

  @override
  String get usageNear =>
      'بیشتر طرح این ماه را مصرف کرده‌اید. برای ادامهٔ باز کردن پنجره‌ها طرح را ارتقا دهید.';

  @override
  String usageGrace(String date) {
    return 'از سقف طرح گذشته‌اید. مشتریان همچنان ثبت‌نام می‌کنند و تا $date می‌توانید پنجرهٔ جدید باز کنید. پس از آن طرح را ارتقا دهید.';
  }

  @override
  String get usageBlocked =>
      'از سقف طرح گذشته‌اید. برای باز کردن پنجرهٔ جدید طرح را ارتقا دهید. پنجره‌های باز و نوبت‌ها تغییری نمی‌کنند.';

  @override
  String get errStoreUnavailable =>
      'Google Play روی این دستگاه در دسترس نیست. آن را نصب یا به‌روزرسانی کنید و دوباره امتحان کنید.';

  @override
  String get homeNavEntries => 'نوبت‌ها';

  @override
  String get homeNavOrgs => 'سازمان‌ها';

  @override
  String get homeNavAbout => 'درباره';

  @override
  String get aboutDeleteAccount => 'حذف حساب من';

  @override
  String get aboutDeleteTitle => 'حساب شما حذف شود؟';

  @override
  String get aboutDeleteBody =>
      'حساب و ثبت‌نام‌های شما برای همیشه حذف می‌شوند، همراه با هر سازمانی که تنها مدیر آن هستید. این کار برگشت‌پذیر نیست.';

  @override
  String get authTagline =>
      'نوبت‌دهی بدون مسابقه و بدون دلال، برای هر سازمانی که به مشتریان نوبت می‌دهد.';

  @override
  String get authConfirmSent =>
      'پیوند تأیید را به ایمیلتان فرستادیم. آن را روی همین گوشی باز کنید تا برنامه شما را وارد کند.';

  @override
  String get authEmail => 'ایمیل';

  @override
  String get authEmailInvalid => 'ایمیل نامعتبر';

  @override
  String get authPassword => 'رمز عبور';

  @override
  String authPasswordShort(int count) {
    return 'دست‌کم $count نویسه';
  }

  @override
  String get authSignUp => 'ساخت حساب';

  @override
  String get authSignIn => 'ورود';

  @override
  String get authHaveAccount => 'حساب دارم: ورود';

  @override
  String get authNoAccount => 'هنوز حساب ندارم: ساخت حساب';

  @override
  String get homeTabExplore => 'جستجو';

  @override
  String get homeTabEntries => 'نوبت‌های من';

  @override
  String get homeTabOrgs => 'سازمان‌های من';

  @override
  String get homeTabAbout => 'درباره';

  @override
  String get homeExploreTitle => 'یافتن سازمان';

  @override
  String get homeExploreHero =>
      'سلام! کد سازمان را وارد کنید تا خدماتش را ببینید و ثبت‌نام کنید.';

  @override
  String get homeEnterCode => 'کد سازمان را وارد کنید';

  @override
  String get homeEnterCodeHelp =>
      'سازمان به شما کدی مثل clinic-sami یا یک کد QR برای اسکن می‌دهد.';

  @override
  String get homeOpen => 'باز کردن';

  @override
  String get homeExploreNote =>
      'برنامه‌ای عمومی برای هر سازمان، به‌ویژه مفید وقتی تقاضا از نوبت‌های موجود بیشتر است. جزئیات در «درباره».';

  @override
  String get homeEntriesHero =>
      'همهٔ نوبت‌هایی که برایشان ثبت‌نام کرده‌اید و نتیجهٔ آن‌ها.';

  @override
  String get homeEntriesEmpty => 'هنوز برای هیچ نوبتی ثبت‌نام نکرده‌اید.';

  @override
  String get homeStatusCancelled => 'لغو شد';

  @override
  String homeStatusRegistered(String time) {
    return 'ثبت‌نام شده · قرعه‌کشی $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'نوبت شما: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'فهرست انتظار · رتبهٔ شما $rank';
  }

  @override
  String get homeOrgsHero =>
      'سازمان‌هایی که مدیریت می‌کنید یا در آن‌ها کار می‌کنید.';

  @override
  String get homeRoleAdmin => 'مدیر';

  @override
  String get homeRoleStaff => 'کارمند';

  @override
  String get homeOrgsEmpty =>
      'هیچ سازمانی را مدیریت نمی‌کنید. اگر به مشتریان نوبت می‌دهید، سازمان خود را بسازید.';

  @override
  String get homeCreateOrg => 'ساخت سازمان جدید';

  @override
  String get aboutHero =>
      'نوبت‌های منصفانه: بدون مسابقه، بدون ربات، بدون دلال.';

  @override
  String get aboutWhoTitle => 'این برنامه برای چه کسانی است؟';

  @override
  String get aboutWhoBody =>
      'هر سازمانی که به مشتریان نوبت می‌دهد: مطب، دانشگاه، مرکز آموزشی، فروشگاه، دفتر خدمات یا ادارهٔ دولتی.';

  @override
  String get aboutWhereTitle => 'کجا بیشترین کمک را می‌کند؟';

  @override
  String get aboutWhereBody =>
      'وقتی تقاضا از نوبت‌های موجود بیشتر است، مردم در ثانیهٔ اول مسابقه می‌دهند، ربات‌ها نوبت‌ها را می‌قاپند و دلال‌ها آن‌ها را دوباره می‌فروشند:';

  @override
  String get aboutWhereList =>
      '• پزشکی که ماه‌ها جلوتر نوبتش پر است\n• ثبت‌نام دوره با ظرفیت محدود\n• عرضهٔ محدود یک محصول\n• خدمت عمومی پرازدحام';

  @override
  String get aboutWhenNotTitle => 'چه وقت به آن نیاز ندارید؟';

  @override
  String get aboutWhenNotBody =>
      'اگر نوبت‌هایتان برای همه کافی است، هر برنامهٔ نوبت‌دهی معمولی کار می‌کند. اینجا هم می‌توانید «به ترتیب ثبت‌نام» را انتخاب کنید تا مثل نوبت‌دهی معمولی کار کند.';

  @override
  String get aboutHowTitle => 'چطور کار می‌کند؟';

  @override
  String get aboutHowBody =>
      '۱. سازمان یک بازهٔ ثبت‌نام باز می‌کند و پیش از شروع ثبت‌نام، اثر انگشت یک عدد مخفی را منتشر می‌کند.\n۲. هر کس یک بار، در هر زمانی از بازه، ثبت‌نام می‌کند. سرعت کمکی نمی‌کند.\n۳. پس از بسته شدن، قرعه‌کشی انجام و راز آشکار می‌شود، پس هر کسی می‌تواند محاسبه را روی گوشی خود تکرار کند و همان نتیجه را بگیرد.\n۴. نوبت متعلق به صاحبش است و قابل انتقال نیست. اگر لغو شود، خودکار به نفر بعدی صف می‌رسد.';

  @override
  String get aboutFairTitle =>
      'چرا «به ترتیب ثبت‌نام» نه؟ آیا قرعه‌کشی منصفانه است؟';

  @override
  String get aboutFairBody =>
      '• وقتی نوبت‌ها از متقاضیان کمترند، «هر که زودتر» به ربات‌ها، اینترنت سریع‌تر و دلال‌هایی پاداش می‌دهد که در ثانیهٔ اول همهٔ نوبت‌ها را می‌گیرند و دوباره می‌فروشند.\n• در قرعه‌کشی، هر کس پیش از مهلت ثبت‌نام کند دقیقاً همان شانس را دارد. ثبت‌نام زودتر سودی ندارد و دیرتر ضرری ندارد؛ مهلت عمومی است.\n• در حالت وزن‌دار، کسانی که قبلاً باخته‌اند شانس بیشتری می‌گیرند، تا ۵ برابر.\n• هر کسی می‌تواند خودش قرعه‌کشی را بررسی کند.\n• اگر نوبت برای همه کافی باشد، سازمان می‌تواند «به ترتیب ثبت‌نام» را انتخاب کند.';

  @override
  String get aboutSignOut => 'خروج';

  @override
  String get orgTitle => 'سازمان';

  @override
  String get orgNotFound => 'سازمانی با این کد نیست.';

  @override
  String get orgYouAdmin => 'شما مدیر این سازمان هستید';

  @override
  String get orgYouStaff => 'شما در این سازمان کار می‌کنید';

  @override
  String get orgManage => 'مدیریت سازمان و خدمات';

  @override
  String get orgNoServices => 'هنوز خدمتی نیست.';

  @override
  String get orgNoWindow => 'اکنون بازهٔ ثبت‌نامی نیست';

  @override
  String orgDrawn(String slots) {
    return 'قرعه‌کشی انجام شد · $slots نوبت';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'ثبت‌نام باز تا $time · $slots نوبت · $count ثبت‌نام';
  }

  @override
  String get orgClosed => 'ثبت‌نام تمام شد · در انتظار قرعه‌کشی';

  @override
  String get orgOpen => 'باز';

  @override
  String get orgClosedChip => 'بسته';

  @override
  String get winTitle => 'نوبت‌ها';

  @override
  String get winDrawn => 'قرعه‌کشی انجام شد';

  @override
  String get winOpen => 'ثبت‌نام باز است';

  @override
  String get winClosed => 'ثبت‌نام بسته است';

  @override
  String winClosesAt(String time) {
    return 'پایان ثبت‌نام: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'ثبت‌نام بسته شد: $time';
  }

  @override
  String get winCommitLabel => 'اثر انگشت عدد مخفی، منتشرشده پیش از ثبت‌نام';

  @override
  String get winCloseAndAssign => 'بستن ثبت‌نام و تخصیص نوبت‌ها';

  @override
  String get winCloseAndDraw => 'بستن ثبت‌نام و انجام قرعه‌کشی';

  @override
  String get winDrawConfirmTitle => 'قرعه‌کشی انجام شود؟';

  @override
  String get winDrawConfirmBody =>
      'ثبت‌نام فوراً بسته می‌شود. این کار برگشت‌پذیر نیست.';

  @override
  String get winDrawDone => 'قرعه‌کشی انجام شد';

  @override
  String get winCounterCheck => 'بررسی در باجه';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'این حساب یا $idLabel قبلاً ثبت‌نام شده است. هر نفر یک ثبت‌نام.';
  }

  @override
  String get winIdentifier => 'شناسه';

  @override
  String get winClosedNotRegistered =>
      'ثبت‌نام بسته است. شما در این بازه ثبت‌نام نکردید.';

  @override
  String get winRegisterOnce => 'یک بار ثبت‌نام کنید';

  @override
  String get winNoRush =>
      'عجله لازم نیست: اولین ثبت‌نام‌کننده با آخرین برابر است.';

  @override
  String get winFullName => 'نام کامل';

  @override
  String get winEnterName => 'نام خود را وارد کنید';

  @override
  String get winIdentHelper =>
      'به‌صورت اثر انگشت رمزنگاری‌شده ذخیره می‌شود، نه به‌صورت عدد. در باجه از شما خواسته می‌شود.';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel را وارد کنید';
  }

  @override
  String get winRegister => 'ثبت‌نام';

  @override
  String get winYouCancelled => 'ثبت‌نام خود را در این بازه لغو کردید.';

  @override
  String get winCancelConfirmTitle => 'ثبت‌نام لغو شود؟';

  @override
  String get winCancelLoseSlot =>
      'نوبت شما به نفر بعدی صف می‌رسد و قابل بازگشت نیست.';

  @override
  String get winCancelNoDraw => 'در قرعه‌کشی شرکت نخواهید کرد.';

  @override
  String get winCancelled => 'لغو شد';

  @override
  String get winCancelMine => 'لغو ثبت‌نام من';

  @override
  String get winYouAreRegistered => 'ثبت‌نام کرده‌اید';

  @override
  String winDrawAfter(String time) {
    return 'قرعه‌کشی پس از $time انجام می‌شود. آن موقع برگردید تا نتیجه را ببینید.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شانس دارید، چون در بازه‌های قبلی برنده نشدید.',
      one: '۱ شانس دارید',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'در فهرست انتظار هستید';

  @override
  String winWaitlistRank(int rank) {
    return 'رتبهٔ شما $rank است. اگر کسی جلوتر از شما لغو کند، نوبتش خودکار به شما می‌رسد.';
  }

  @override
  String get winYouGotSlot => 'نوبت دارید';

  @override
  String get winShowCode =>
      'این کد را در باجه نشان دهید. قابل انتقال به دیگری نیست.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'این کد را همراه با $idLabel در باجه نشان دهید. قابل انتقال به دیگری نیست.';
  }

  @override
  String get winStatAttempts => 'درخواست‌های ارسالی';

  @override
  String get winStatRegistered => 'ثبت‌نام‌شده';

  @override
  String get winStatRejected => 'تکراری‌های ردشده';

  @override
  String get winStatSlots => 'نوبت‌های موجود';

  @override
  String get winBoardTitle => 'نتیجهٔ عمومی';

  @override
  String get winBoardHint =>
      'برای لغو نوبت یک نفر، نامش را لمس و نگه دارید (مثلاً عدم حضور).';

  @override
  String get winBoardEmpty => 'کسی ثبت‌نام نکرد.';

  @override
  String get winStatusCancelled => 'لغو شد';

  @override
  String get winStatusWaitlist => 'فهرست انتظار';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شانس',
      one: '۱ شانس',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'شما';

  @override
  String winCancelEntryTitle(String name) {
    return 'نوبت $name لغو شود؟';
  }

  @override
  String get winCancelEntryBody => 'به نفر بعدی صف می‌رسد.';

  @override
  String get winVerifyBadCommit =>
      'عدد مخفی با اثر انگشتی که پیش از ثبت‌نام منتشر شده بود مطابقت ندارد.';

  @override
  String get winVerifyOk =>
      'عدد مخفی با اثر انگشت مطابقت دارد و ترتیبی که گوشی شما محاسبه کرد دقیقاً با ترتیب منتشرشده یکی است.';

  @override
  String get winVerifyBadOrder =>
      'عدد مخفی درست است، اما ترتیب منتشرشده با محاسبه مطابقت ندارد!';

  @override
  String get winVerifyTitle => 'به هیچ‌کس اعتماد نکنید: خودتان بررسی کنید';

  @override
  String get winVerifyBody =>
      'این عدد مخفی است که پس از قرعه‌کشی آشکار شد. گوشی شما بدون پرسیدن از سرور، ترتیب را از آن محاسبه می‌کند.';

  @override
  String get winVerifyButton => 'محاسبهٔ دوباره روی گوشی من';

  @override
  String get counterTitle => 'بررسی در باجه';

  @override
  String get counterCode => 'کد نوبت';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel ارائه‌شده';
  }

  @override
  String get counterCheck => 'بررسی';

  @override
  String get counterValid => 'نوبت معتبر';

  @override
  String get counterNoMatch =>
      'مطابقت ندارد: کد اشتباه است، لغو شده یا متعلق به این شخص نیست.';

  @override
  String get adminNewOrg => 'سازمان جدید';

  @override
  String get adminNewOrgIntro =>
      'این برنامه برای هر سازمانی که نوبت می‌دهد کار می‌کند. بیشترین کمک را وقتی می‌کند که تقاضا برای نوبت‌هایتان بیش از توانتان باشد: قرعه‌کشی به مسابقه، رزرو با ربات و فروش دوبارهٔ نوبت‌ها پایان می‌دهد.';

  @override
  String get adminOrgDetails => 'مشخصات سازمان';

  @override
  String get adminOrgName => 'نام سازمان';

  @override
  String get adminOrgNameHint => 'مطب دکتر سامی';

  @override
  String get adminEnterName => 'نام را وارد کنید';

  @override
  String get adminShareCode => 'کد اشتراک';

  @override
  String get adminShareCodeHelper => 'مشتریان این کد را وارد می‌کنند';

  @override
  String get adminSlugInvalid => 'حروف کوچک انگلیسی، عدد و خط تیره (۳ تا ۳۰)';

  @override
  String get adminShortDescOptional => 'توضیح کوتاه (اختیاری)';

  @override
  String get adminCreate => 'ساختن';

  @override
  String get adminShareTitle => 'سازمان خود را با مشتریان به اشتراک بگذارید';

  @override
  String get adminShareHint =>
      'مشتریان این کد را در «یافتن سازمان» وارد می‌کنند.';

  @override
  String get adminServices => 'خدمات';

  @override
  String get adminNoServices => 'هنوز خدمتی نیست';

  @override
  String get adminEdit => 'ویرایش';

  @override
  String get adminOpenWindowTooltip => 'باز کردن بازهٔ ثبت‌نام';

  @override
  String get adminAddService => 'افزودن خدمت';

  @override
  String get adminTeam => 'تیم';

  @override
  String get adminTeamHelp =>
      'کارمندان نوبت‌ها را در باجه بررسی می‌کنند و غایبان را لغو می‌کنند. مدیران همه‌چیز را مدیریت می‌کنند. شخص باید پیش از افزوده شدن، یک بار وارد برنامه شده باشد.';

  @override
  String get adminEmail => 'ایمیل';

  @override
  String get adminRoleStaff => 'کارمند';

  @override
  String get adminRoleAdmin => 'مدیر';

  @override
  String get adminRoleCustomer => 'مشتری';

  @override
  String get adminAdded => 'افزوده شد';

  @override
  String get adminAdd => 'افزودن';

  @override
  String get adminNewService => 'خدمت جدید';

  @override
  String get adminEditService => 'ویرایش خدمت';

  @override
  String get adminServiceDetails => 'مشخصات خدمت';

  @override
  String get adminServiceName => 'نام خدمت';

  @override
  String get adminServiceNameHint => 'ویزیت اول';

  @override
  String get adminBranchOptional => 'شعبه یا مکان (اختیاری)';

  @override
  String get adminDescOptional => 'توضیحات (اختیاری)';

  @override
  String get adminAllocationMode => 'نحوهٔ تخصیص نوبت‌ها';

  @override
  String get adminPreventDuplicates => 'جلوگیری از ثبت‌نام تکراری';

  @override
  String get adminPreventDuplicatesHelp =>
      'همیشه: یک ثبت‌نام برای هر حساب. همچنین می‌توانید شماره‌ای بخواهید که در باجه بررسی شود تا یک نفر نتواند با چند حساب ثبت‌نام کند.';

  @override
  String get adminRequireId => 'درخواست شمارهٔ شناسایی از مشتری';

  @override
  String get adminFieldName => 'نام فیلد';

  @override
  String get adminFieldNameHint => 'کد ملی، شمارهٔ پرونده، شمارهٔ دانشجویی…';

  @override
  String get adminEnterFieldName => 'نام فیلد را وارد کنید';

  @override
  String get adminSave => 'ذخیره';

  @override
  String get adminSaved => 'ذخیره شد';

  @override
  String adminWindowTitle(String name) {
    return 'بازه: $name';
  }

  @override
  String get adminWhenCloses => 'ثبت‌نام کی بسته می‌شود؟';

  @override
  String get adminFifoCloseHint =>
      'می‌توانید نوبت‌ها را زودتر هم از صفحهٔ بازه توزیع کنید.';

  @override
  String get adminLotteryCloseHint =>
      'سپس در صفحهٔ بازه «انجام قرعه‌کشی» را بزنید. می‌توانید زودتر هم انجامش دهید.';

  @override
  String get adminSlotsToHandOut => 'نوبت‌های قابل توزیع';

  @override
  String adminFromDay(String date) {
    return 'از $date';
  }

  @override
  String get adminDaysCount => 'تعداد روزها';

  @override
  String adminFromTime(String time) {
    return 'از $time';
  }

  @override
  String adminToTime(String time) {
    return 'تا $time';
  }

  @override
  String get adminSlotLength => 'مدت هر نوبت';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '۱ دقیقه',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مجموع: $count نوبت',
      one: 'مجموع: ۱ نوبت',
      zero: 'بدون نوبت',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'اولین نوبت باید پس از بسته شدن ثبت‌نام باشد.';

  @override
  String adminMaxSlots(int max) {
    return 'حداکثر $max نوبت در هر بازه.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count بیشتر';
  }

  @override
  String get adminRegistrationOpened => 'ثبت‌نام باز شد';

  @override
  String get adminOpenAndPublish => 'باز کردن ثبت‌نام و انتشار اثر انگشت راز';

  @override
  String get plansNameFree => 'رایگان';

  @override
  String get plansNameFair => 'منصفانه';

  @override
  String get plansNameSeniority => 'سابقه';

  @override
  String get plansTitle => 'طرح‌ها و قیمت‌ها';

  @override
  String get plansHero =>
      'هزینهٔ طرح را سازمان می‌پردازد. مشتریان همیشه رایگان ثبت‌نام می‌کنند.';

  @override
  String plansCurrentIs(String plan) {
    return 'طرح فعلی: $plan';
  }

  @override
  String get plansCurrent => 'طرح فعلی';

  @override
  String get plansUpgrade => 'ارتقا';

  @override
  String get plansChoose => 'انتخاب';

  @override
  String plansUpgraded(String plan) {
    return 'سازمان شما اکنون در طرح $plan است';
  }

  @override
  String get plansFreePrice => 'رایگان';

  @override
  String plansPerMonth(String price) {
    return '$price / ماه';
  }

  @override
  String get plansSuitsFree =>
      'برای جاهایی که تقاضا به‌ندرت از نوبت‌ها بیشتر می‌شود: به ترتیب ثبت‌نام.';

  @override
  String get plansSuitsFair =>
      'برای جاهای شلوغ که مردم برای نوبت مسابقه می‌دهند: قرعه‌کشی منصفانه و قابل بررسی به مسابقه و ربات‌ها پایان می‌دهد.';

  @override
  String get plansSuitsSeniority =>
      'برای نوبت‌های کمیاب که برخی مدام می‌بازند: کسانی که بیشتر از همه منتظر مانده‌اند نوبت تضمینی می‌گیرند.';

  @override
  String get plansFeatFifo => 'به ترتیب ثبت‌نام';

  @override
  String get plansFeatOneEntry => 'یک ثبت‌نام برای هر شناسه';

  @override
  String get plansFeatSlotOwner =>
      'نوبت به صاحبش وابسته است و در باجه بررسی می‌شود';

  @override
  String get plansFeatReassign =>
      'نوبت‌های لغوشده خودکار دوباره واگذار می‌شوند';

  @override
  String get plansFeatLottery => 'قرعه‌کشی: بدون مسابقه در ثانیهٔ شروع';

  @override
  String get plansFeatWeighted =>
      'قرعه‌کشی وزن‌دار (گروه‌های اولویت‌دار شانس بیشتری دارند)';

  @override
  String get plansFeatVerifiable => 'قرعه‌کشی قابل بررسی برای همه';

  @override
  String get plansFeatNoSprint => 'بدون دویدن در ثانیهٔ باز شدن ثبت‌نام';

  @override
  String get plansFeatBots => 'ربات‌ها هم مثل همه فقط یک ثبت‌نام دارند';

  @override
  String get plansFeatSeniority =>
      'قرعه‌کشی با سابقهٔ انتظار: پس از N باخت پیاپی، نوبت تضمینی';

  @override
  String get plansFeatNoShow => 'غایبان ۱۴ روز مسدود می‌شوند';

  @override
  String get plansCompareTitle => 'مقایسهٔ منصفانه';

  @override
  String get plansRowPrice => 'ثبت‌نام رایگان برای مشتریان';

  @override
  String get plansRowOneEntry => 'یک ثبت‌نام برای هر نفر';

  @override
  String get plansRowNoRace => 'بدون مسابقه برای ثانیهٔ اول';

  @override
  String get plansRowBots => 'ربات‌ها برتری ندارند';

  @override
  String get plansRowVerifiable => 'نتیجه قابل بررسی است';

  @override
  String get plansRowPriority => 'به منتظران پاداش می‌دهد';

  @override
  String get plansRowLosers => 'نوبت تضمینی پس از باخت‌های مکرر';

  @override
  String get plansRowNoShow => 'جریمه برای غیبت';

  @override
  String get plansCompareLegend =>
      '✓ دارد · ◐ تا حدی (قرعه‌کشی وزن‌دار شانس بیشتری می‌دهد، نه تضمین) · ✗ ندارد';

  @override
  String get plansNote =>
      'مشتریان همیشه رایگان ثبت‌نام می‌کنند. اشتراک‌ها هر ماه از طریق Google Play تمدید می‌شوند و هر زمان قابل لغو هستند.';

  @override
  String get plansTestMode => 'حالت آزمایشی: بدون پرداخت واقعی';

  @override
  String get adminPlanTitle => 'طرح';

  @override
  String get adminPlanHelp =>
      'طرح شما تعیین می‌کند خدمات‌تان از کدام روش‌های تخصیص استفاده کنند.';

  @override
  String get adminPlansButton => 'طرح‌ها و قیمت‌ها';

  @override
  String adminNeedsPlan(String plan) {
    return 'نیازمند $plan';
  }

  @override
  String get adminSeniorTitle => 'سابقهٔ انتظار';

  @override
  String get adminSeniorAfter => 'تعداد باخت تا نوبت تضمینی';

  @override
  String get adminSeniorAfterHelp =>
      'هر کس این تعداد قرعه‌کشی را پشت سر هم باخته باشد، زودتر نوبت می‌گیرد (۲ تا ۱۰).';

  @override
  String get adminSeniorShare => 'حداکثر ٪ نوبت‌های تضمینی';

  @override
  String get adminSeniorShareHelp =>
      'بقیه طبق معمول با قرعه‌کشی تعیین می‌شوند (۱۰ تا ۱۰۰).';

  @override
  String get adminSeniorDays => 'روزها تا منقضی شدن باخت‌ها';

  @override
  String get adminSeniorDaysHelp =>
      'باخت‌های قدیمی‌تر دیگر شمرده نمی‌شوند (۷ تا ۳۶۵).';

  @override
  String get adminSeniorNoShow =>
      'کسانی که در نوبت خود حاضر نشوند ۱۴ روز مسدود می‌شوند؛ کارکنان غیبت را در باجه ثبت می‌کنند.';

  @override
  String get adminSeniorNeedsId =>
      'برای حالت سابقه لازم است تا باخت‌ها به همان شخص تعلق بگیرند.';

  @override
  String adminNumberRange(int min, int max) {
    return 'یک عدد صحیح از $min تا $max وارد کنید';
  }

  @override
  String get aboutPlansTitle => 'طرح‌ها';

  @override
  String get aboutPlansBody =>
      'سازمان‌ها طرح انتخاب می‌کنند؛ مشتریان همیشه رایگان ثبت‌نام می‌کنند.';

  @override
  String get aboutPlanFree => 'به ترتیب ثبت‌نام.';

  @override
  String get aboutPlanFair =>
      'در ماه: قرعه‌کشی، قرعه‌کشی وزن‌دار، قرعه‌کشی قابل بررسی، بدون مسابقه، ربات‌ها یک ثبت‌نام دارند.';

  @override
  String get aboutPlanSeniority =>
      'در ماه: همهٔ امکانات طرح منصفانه به‌علاوهٔ نوبت تضمینی پس از باخت‌های مکرر و مسدودسازی غایبان.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'سابقهٔ انتظار: هر کس $after قرعه‌کشی پشت سر هم باخته باشد، این بار نوبت تضمینی می‌گیرد. تا $share٪ نوبت‌ها به کسانی می‌رسد که بیشتر منتظر مانده‌اند و بقیه با قرعه‌کشی.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دور منتظر مانده‌اید.',
      one: '$n دور منتظر مانده‌اید.',
      zero: 'هنوز در هیچ قرعه‌کشی‌ای نباخته‌اید.',
    );
    return '$_temp0 پس از $after باخت پیاپی، نوبت شما تضمین می‌شود.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n از $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'در این دور واجد نوبت تضمینی هستید (تا $share٪ نوبت‌ها به کسانی می‌رسد که بیشتر منتظر مانده‌اند).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'سابقه · $n دور انتظار',
      one: 'سابقه · $n دور انتظار',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'ردیف‌های دارای برچسب سابقه اول می‌آیند (بیشترین باخت اول)، سپس بقیه بر اساس امتیاز قرعه‌کشی. بررسی این را هم دوباره محاسبه می‌کند.';

  @override
  String get counterMarkNoShow => 'ثبت غیبت';

  @override
  String get counterNoShowTitle => 'غیبت ثبت شود؟';

  @override
  String get counterNoShowBody =>
      'فقط اگر شخص نیامده است از این استفاده کنید. در حالت سابقه، او ۱۴ روز از این خدمت مسدود می‌شود.';

  @override
  String get counterNoShowDone => 'غیبت ثبت شد';

  @override
  String get counterNoShowFailed => 'نوبت منطبقی برای ثبت وجود ندارد';
}
