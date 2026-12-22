// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'الدور العادل';

  @override
  String get notConfigured =>
      'هذه النسخة بُنيت بدون عنوان الخادم.\nأعد البناء مع SUPABASE_URL و SUPABASE_ANON_KEY.';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'نُسخ';

  @override
  String get retry => 'أعد المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get language => 'اللغة';

  @override
  String get systemLanguage => 'لغة الجهاز';

  @override
  String get modeLottery => 'قرعة';

  @override
  String get modeWeighted => 'قرعة بأوزان';

  @override
  String get modeFifo => 'بالترتيب الزمني';

  @override
  String get modeLotteryHelp =>
      'الكل يسجّل خلال مدة، ثم قرعة يتحقق منها أي شخص. وقت التسجيل لا يهم.';

  @override
  String get modeWeightedHelp =>
      'مثل القرعة، لكن من خسر في نوافذ سابقة يحصل على فرصة أكبر (حتى 5 أضعاف).';

  @override
  String get modeFifoHelp =>
      'من سجّل أولاً يأخذ أول موعد. مناسب حين تكفي المواعيد الجميع.';

  @override
  String get errNotAllowed => 'ليست لديك صلاحية لهذا الإجراء.';

  @override
  String get errWindowClosed => 'نافذة التسجيل مغلقة.';

  @override
  String get errWindowOpen =>
      'توجد نافذة مفتوحة لهذه الخدمة. أجرِ قرعتها أولاً.';

  @override
  String get errUserNotFound =>
      'لا يوجد مستخدم بهذا البريد. يجب أن يسجّل الدخول في التطبيق مرة أولاً.';

  @override
  String get errInvalidInput => 'بيانات غير صحيحة. راجع الحقول.';

  @override
  String get errSignIn => 'سجّل الدخول أولاً.';

  @override
  String get errSlugTaken => 'رمز الجهة مستخدم. اختر رمزاً آخر.';

  @override
  String get errSlugFormat =>
      'الرمز: حروف إنجليزية صغيرة وأرقام وشرطة، من 3 إلى 30.';

  @override
  String get errLogin => 'البريد أو كلمة المرور غير صحيحة.';

  @override
  String get errOffline => 'لا يوجد اتصال بالإنترنت.';

  @override
  String errGeneric(String details) {
    return 'حدث خطأ: $details';
  }

  @override
  String get modeSeniority => 'قرعة بأقدمية الانتظار';

  @override
  String get modeSeniorityHelp =>
      'قرعة، لكن من خسر عدة مرات متتالية يُضمن له موعد في المرة التالية. لا أحد ينتظر للأبد.';

  @override
  String get errPlanRequired =>
      'طريقة التوزيع هذه ليست في خطة جهتك. رقِّ الخطة أولاً.';

  @override
  String get errNoShowPenalty =>
      'لم تحضر موعدك الأخير، فلا يمكنك التسجيل في هذه الخدمة لبضعة أيام.';

  @override
  String get errIdRequired =>
      'نمط الأقدمية يحتاج حقل هوية (مثل الرقم القومي) ليُحسب كل شخص مرة واحدة.';

  @override
  String get errPlanLimit =>
      'وصلت إلى الحد المسموح في باقتك. رقِّ الباقة لإضافة المزيد.';

  @override
  String get plansNameBusiness => 'مؤسسات';

  @override
  String get plansSuitsBusiness =>
      'للمراكز الكبيرة التي تخدم آلاف العملاء كل شهر.';

  @override
  String plansMonthly(String n) {
    return 'حتى $n تسجيل في الشهر';
  }

  @override
  String get plansMonthlyUnlimited => 'تسجيلات بلا حد';

  @override
  String get plansVolumeNote =>
      'السعر يتبع حجمك: حين يتجاوز عملاؤك باقتك تنتقل إلى الباقة التالية. ولا يُرفض أي عميل أبدًا.';

  @override
  String usageOf(String used, String limit) {
    return 'هذا الشهر: $used من $limit تسجيل';
  }

  @override
  String usageUnlimited(String used) {
    return 'هذا الشهر: $used تسجيل';
  }

  @override
  String get usageNear =>
      'استخدمت معظم باقتك هذا الشهر. رقِّ الباقة لتستمر في فتح النوافذ.';

  @override
  String usageGrace(String date) {
    return 'تجاوزت حد باقتك. ما زال العملاء يسجّلون، ويمكنك فتح نوافذ جديدة حتى $date، ثم يلزم ترقية الباقة.';
  }

  @override
  String get usageBlocked =>
      'تجاوزت حد باقتك. رقِّ الباقة لفتح نوافذ جديدة. النوافذ المفتوحة والمواعيد المحجوزة لا تتأثر.';

  @override
  String get errStoreUnavailable =>
      'متجر Google Play غير متاح على هذا الجهاز. ثبّته أو حدّثه ثم حاول مرة أخرى.';

  @override
  String get homeNavEntries => 'مواعيدي';

  @override
  String get homeNavOrgs => 'جهاتي';

  @override
  String get homeNavAbout => 'عن التطبيق';

  @override
  String get aboutDeleteAccount => 'حذف حسابي';

  @override
  String get aboutDeleteTitle => 'حذف حسابك؟';

  @override
  String get aboutDeleteBody =>
      'سيُحذف حسابك وتسجيلاتك نهائياً، ومعها كل جهة أنت مديرها الوحيد. لا يمكن التراجع عن ذلك.';

  @override
  String get authTagline =>
      'مواعيد بلا سباق ولا وسطاء، لأي جهة تنظّم مواعيد لزبائنها.';

  @override
  String get authConfirmSent =>
      'أرسلنا رابط تأكيد إلى بريدك. افتحه من هذا الهاتف فيُفتح التطبيق وتدخل مباشرة.';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authEmailInvalid => 'بريد غير صحيح';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String authPasswordShort(int count) {
    return '$count أحرف على الأقل';
  }

  @override
  String get authSignUp => 'إنشاء حساب';

  @override
  String get authSignIn => 'تسجيل الدخول';

  @override
  String get authHaveAccount => 'عندي حساب: تسجيل الدخول';

  @override
  String get authNoAccount => 'ليس عندي حساب: إنشاء حساب';

  @override
  String get homeTabExplore => 'ابحث';

  @override
  String get homeTabEntries => 'مواعيدي';

  @override
  String get homeTabOrgs => 'جهاتي';

  @override
  String get homeTabAbout => 'عن التطبيق';

  @override
  String get homeExploreTitle => 'ابحث عن جهة';

  @override
  String get homeExploreHero => 'أهلاً بك! ادخل رمز الجهة لترى خدماتها وتسجّل.';

  @override
  String get homeEnterCode => 'ادخل رمز الجهة';

  @override
  String get homeEnterCodeHelp =>
      'تعطيك الجهة رمزاً مثل clinic-sami، أو تمسح رمز QR الذي تعرضه.';

  @override
  String get homeOpen => 'افتح';

  @override
  String get homeExploreNote =>
      'تطبيق عام لأي جهة، ويفيد أكثر حين يزيد الطلب على المواعيد. التفاصيل في \"عن التطبيق\".';

  @override
  String get homeEntriesHero => 'كل المواعيد التي سجّلت فيها ونتيجتها.';

  @override
  String get homeEntriesEmpty => 'لم تسجّل في أي موعد بعد.';

  @override
  String get homeStatusCancelled => 'ملغى';

  @override
  String homeStatusRegistered(String time) {
    return 'مسجّل · القرعة $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'موعدك: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'قائمة الانتظار · ترتيبك $rank';
  }

  @override
  String get homeOrgsHero => 'الجهات التي تديرها أو تعمل فيها.';

  @override
  String get homeRoleAdmin => 'مدير';

  @override
  String get homeRoleStaff => 'موظف';

  @override
  String get homeOrgsEmpty =>
      'لا تدير أي جهة. إن كنت تنظّم مواعيد لزبائنك، أنشئ جهتك.';

  @override
  String get homeCreateOrg => 'أنشئ جهة جديدة';

  @override
  String get aboutHero => 'مواعيد عادلة: بلا سباق ولا بوتات ولا وسطاء.';

  @override
  String get aboutWhoTitle => 'لمن هذا التطبيق؟';

  @override
  String get aboutWhoBody =>
      'لأي جهة تنظّم مواعيد لزبائنها: عيادة، جامعة، مركز تدريب، متجر، مكتب خدمات، أو جهة حكومية.';

  @override
  String get aboutWhereTitle => 'أين يفيد أكثر؟';

  @override
  String get aboutWhereBody =>
      'حين يكون الطلب أكبر من المواعيد المتاحة، فيتسابق الناس في أول ثانية، وتحجز البوتات، ويبيع الوسطاء:';

  @override
  String get aboutWhereList =>
      '• طبيب حجزه ممتلئ لأشهر\n• تسجيل مواد أو دورات بمقاعد محدودة\n• إصدار محدود من منتج\n• خدمة عامة عليها زحام';

  @override
  String get aboutWhenNotTitle => 'متى لا تحتاجه؟';

  @override
  String get aboutWhenNotBody =>
      'إن كانت مواعيدك تكفي الجميع، فأي تطبيق حجز عادي يكفيك. ويمكنك هنا أيضاً اختيار \"بالترتيب الزمني\" فيعمل كحجز عادي.';

  @override
  String get aboutHowTitle => 'كيف يعمل؟';

  @override
  String get aboutHowBody =>
      '1. تفتح الجهة نافذة تسجيل، وتنشر بصمة رقم سري قبل أن يبدأ التسجيل.\n2. يسجّل كل شخص مرة واحدة في أي وقت خلال النافذة. السرعة لا تفيد.\n3. بعد الإغلاق تُجرى القرعة ويُكشف الرقم السري، فيعيد أي شخص الحساب على هاتفه ويحصل على النتيجة نفسها.\n4. الموعد مربوط بصاحبه ولا يُنقل. وإن أُلغي، يذهب تلقائياً للتالي في الترتيب.';

  @override
  String get aboutFairTitle => 'لماذا لا يكون الدور لمن سبق؟ وهل القرعة عادلة؟';

  @override
  String get aboutFairBody =>
      '• حين تكون المواعيد أقل من الطالبين، فإن \"من سبق\" يكافئ البوتات والإنترنت الأسرع والوسطاء الذين يحجزون كل المواعيد في أول ثانية ثم يبيعونها.\n• في القرعة، كل من سجّل قبل الموعد النهائي له الفرصة نفسها تماماً. التسجيل المبكر لا يزيدها والمتأخر لا ينقصها، والموعد النهائي معلن.\n• في الوضع المرجّح، من خسر سابقاً يحصل على فرص إضافية حتى 5 أضعاف.\n• يستطيع أي شخص التحقق من القرعة بنفسه.\n• وإن كانت المواعيد تكفي الجميع، تستطيع الجهة اختيار \"بالترتيب الزمني\".';

  @override
  String get aboutSignOut => 'تسجيل الخروج';

  @override
  String get orgTitle => 'الجهة';

  @override
  String get orgNotFound => 'لا توجد جهة بهذا الرمز.';

  @override
  String get orgYouAdmin => 'أنت مدير هذه الجهة';

  @override
  String get orgYouStaff => 'أنت موظف في هذه الجهة';

  @override
  String get orgManage => 'إدارة الجهة والخدمات';

  @override
  String get orgNoServices => 'لا توجد خدمات بعد.';

  @override
  String get orgNoWindow => 'لا توجد نافذة تسجيل حالياً';

  @override
  String orgDrawn(String slots) {
    return 'أُجريت القرعة · $slots موعد';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'التسجيل مفتوح حتى $time · $slots موعد · $count مسجّل';
  }

  @override
  String get orgClosed => 'انتهى التسجيل · بانتظار القرعة';

  @override
  String get orgOpen => 'مفتوح';

  @override
  String get orgClosedChip => 'مغلق';

  @override
  String get winTitle => 'المواعيد';

  @override
  String get winDrawn => 'أُجريت القرعة';

  @override
  String get winOpen => 'التسجيل مفتوح';

  @override
  String get winClosed => 'التسجيل مغلق';

  @override
  String winClosesAt(String time) {
    return 'يُغلق التسجيل: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'أُغلق التسجيل: $time';
  }

  @override
  String get winCommitLabel => 'بصمة الرقم السري، نُشرت قبل التسجيل';

  @override
  String get winCloseAndAssign => 'أغلق التسجيل ووزّع المواعيد';

  @override
  String get winCloseAndDraw => 'أغلق التسجيل وأجرِ القرعة';

  @override
  String get winDrawConfirmTitle => 'إجراء القرعة؟';

  @override
  String get winDrawConfirmBody => 'سيُغلق التسجيل فوراً ولا يمكن التراجع.';

  @override
  String get winDrawDone => 'تمت القرعة';

  @override
  String get winCounterCheck => 'فحص عند الشباك';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'هذا الحساب أو $idLabel مسجّل بالفعل. تسجيل واحد لكل شخص.';
  }

  @override
  String get winIdentifier => 'المعرّف';

  @override
  String get winClosedNotRegistered => 'التسجيل مغلق. لم تسجّل في هذه النافذة.';

  @override
  String get winRegisterOnce => 'سجّل مرة واحدة';

  @override
  String get winNoRush => 'لا داعي للعجلة: أول مسجّل يساوي آخر مسجّل.';

  @override
  String get winFullName => 'الاسم الكامل';

  @override
  String get winEnterName => 'أدخل اسمك';

  @override
  String get winIdentHelper =>
      'يُحفظ كبصمة مشفّرة، لا كرقم. ستُسأل عنه عند الشباك.';

  @override
  String winEnterIdent(String idLabel) {
    return 'أدخل $idLabel';
  }

  @override
  String get winRegister => 'سجّل';

  @override
  String get winYouCancelled => 'ألغيت تسجيلك في هذه النافذة.';

  @override
  String get winCancelConfirmTitle => 'إلغاء التسجيل؟';

  @override
  String get winCancelLoseSlot =>
      'سيذهب موعدك للتالي في الترتيب ولا يمكن استعادته.';

  @override
  String get winCancelNoDraw => 'لن تدخل القرعة.';

  @override
  String get winCancelled => 'أُلغي';

  @override
  String get winCancelMine => 'ألغِ تسجيلي';

  @override
  String get winYouAreRegistered => 'أنت مسجّل';

  @override
  String winDrawAfter(String time) {
    return 'تُجرى القرعة بعد $time. ارجع بعدها لترى نتيجتك.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count فرص لأنك لم تفز في نوافذ سابقة.',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'أنت في قائمة الانتظار';

  @override
  String winWaitlistRank(int rank) {
    return 'ترتيبك $rank. إن ألغى أحد قبلك، ينتقل موعده إليك تلقائياً.';
  }

  @override
  String get winYouGotSlot => 'لك موعد';

  @override
  String get winShowCode => 'اعرض هذا الرمز عند الشباك. لا يمكن نقله لغيرك.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'اعرض هذا الرمز مع $idLabel عند الشباك. لا يمكن نقله لغيرك.';
  }

  @override
  String get winStatAttempts => 'طلبات أُرسلت';

  @override
  String get winStatRegistered => 'مسجّلون';

  @override
  String get winStatRejected => 'مكررة رُفضت';

  @override
  String get winStatSlots => 'المواعيد المتاحة';

  @override
  String get winBoardTitle => 'النتيجة العلنية';

  @override
  String get winBoardHint =>
      'اضغط مطولاً على اسم لإلغاء موعده (مثلاً لعدم الحضور).';

  @override
  String get winBoardEmpty => 'لم يسجّل أحد.';

  @override
  String get winStatusCancelled => 'ملغى';

  @override
  String get winStatusWaitlist => 'قائمة الانتظار';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرص',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'أنت';

  @override
  String winCancelEntryTitle(String name) {
    return 'إلغاء موعد $name؟';
  }

  @override
  String get winCancelEntryBody => 'سيذهب للتالي في الترتيب.';

  @override
  String get winVerifyBadCommit =>
      'الرقم السري لا يطابق البصمة المنشورة قبل التسجيل.';

  @override
  String get winVerifyOk =>
      'الرقم السري يطابق البصمة، والترتيب المحسوب على هاتفك يطابق المنشور تماماً.';

  @override
  String get winVerifyBadOrder =>
      'الرقم السري صحيح، لكن الترتيب المنشور لا يطابق الحساب!';

  @override
  String get winVerifyTitle => 'لا تثق بأحد: تحقق بنفسك';

  @override
  String get winVerifyBody =>
      'هذا هو الرقم السري الذي كُشف بعد القرعة. يحسب هاتفك الترتيب منه دون الرجوع للخادم.';

  @override
  String get winVerifyButton => 'أعد الحساب على هاتفي';

  @override
  String get counterTitle => 'فحص عند الشباك';

  @override
  String get counterCode => 'رمز الموعد';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel المعروض';
  }

  @override
  String get counterCheck => 'افحص';

  @override
  String get counterValid => 'موعد صحيح';

  @override
  String get counterNoMatch =>
      'لا تطابق: الرمز غير صحيح، أو ملغى، أو لا يخص هذا الشخص.';

  @override
  String get adminNewOrg => 'جهة جديدة';

  @override
  String get adminNewOrgIntro =>
      'يصلح التطبيق لأي جهة تنظّم مواعيد. ويفيدك أكثر إن كان الطلب على مواعيدك أكبر مما تستطيع تقديمه: القرعة تنهي السباق والحجز بالبوتات وبيع المواعيد.';

  @override
  String get adminOrgDetails => 'بيانات الجهة';

  @override
  String get adminOrgName => 'اسم الجهة';

  @override
  String get adminOrgNameHint => 'عيادة د. سامي';

  @override
  String get adminEnterName => 'أدخل الاسم';

  @override
  String get adminShareCode => 'رمز المشاركة';

  @override
  String get adminShareCodeHelper => 'يكتب الزبائن هذا الرمز';

  @override
  String get adminSlugInvalid => 'حروف إنجليزية صغيرة وأرقام وشرطة (3–30)';

  @override
  String get adminShortDescOptional => 'وصف قصير (اختياري)';

  @override
  String get adminCreate => 'أنشئ';

  @override
  String get adminShareTitle => 'شارك جهتك مع زبائنك';

  @override
  String get adminShareHint => 'يكتب الزبون هذا الرمز في \"ابحث عن جهة\".';

  @override
  String get adminServices => 'الخدمات';

  @override
  String get adminNoServices => 'لا خدمات بعد';

  @override
  String get adminEdit => 'تعديل';

  @override
  String get adminOpenWindowTooltip => 'افتح نافذة تسجيل';

  @override
  String get adminAddService => 'أضف خدمة';

  @override
  String get adminTeam => 'الفريق';

  @override
  String get adminTeamHelp =>
      'الموظف يفحص المواعيد عند الشباك ويلغي من لم يحضر. المدير يدير كل شيء. يجب أن يسجّل الشخص الدخول في التطبيق مرة قبل إضافته.';

  @override
  String get adminEmail => 'البريد الإلكتروني';

  @override
  String get adminRoleStaff => 'موظف';

  @override
  String get adminRoleAdmin => 'مدير';

  @override
  String get adminRoleCustomer => 'زبون';

  @override
  String get adminAdded => 'أُضيف';

  @override
  String get adminAdd => 'أضف';

  @override
  String get adminNewService => 'خدمة جديدة';

  @override
  String get adminEditService => 'تعديل الخدمة';

  @override
  String get adminServiceDetails => 'بيانات الخدمة';

  @override
  String get adminServiceName => 'اسم الخدمة';

  @override
  String get adminServiceNameHint => 'كشف أول';

  @override
  String get adminBranchOptional => 'الفرع أو المكان (اختياري)';

  @override
  String get adminDescOptional => 'وصف (اختياري)';

  @override
  String get adminAllocationMode => 'طريقة توزيع المواعيد';

  @override
  String get adminPreventDuplicates => 'منع التسجيل المكرر';

  @override
  String get adminPreventDuplicatesHelp =>
      'دائماً: تسجيل واحد لكل حساب. ويمكنك أيضاً طلب رقم يُفحص عند الشباك، فلا يستطيع شخص التسجيل بعدة حسابات.';

  @override
  String get adminRequireId => 'اطلب رقماً تعريفياً من الزبون';

  @override
  String get adminFieldName => 'اسم الحقل';

  @override
  String get adminFieldNameHint => 'رقم الهوية، رقم الملف، رقم الطالب…';

  @override
  String get adminEnterFieldName => 'أدخل اسم الحقل';

  @override
  String get adminSave => 'احفظ';

  @override
  String get adminSaved => 'حُفظت';

  @override
  String adminWindowTitle(String name) {
    return 'نافذة: $name';
  }

  @override
  String get adminWhenCloses => 'متى يُغلق التسجيل؟';

  @override
  String get adminFifoCloseHint =>
      'يمكنك أيضاً توزيع المواعيد قبل ذلك من صفحة النافذة.';

  @override
  String get adminLotteryCloseHint =>
      'بعدها تضغط \"أجرِ القرعة\" من صفحة النافذة. ويمكنك إجراؤها مبكراً.';

  @override
  String get adminSlotsToHandOut => 'المواعيد التي ستوزَّع';

  @override
  String adminFromDay(String date) {
    return 'من يوم $date';
  }

  @override
  String get adminDaysCount => 'عدد الأيام';

  @override
  String adminFromTime(String time) {
    return 'من $time';
  }

  @override
  String adminToTime(String time) {
    return 'إلى $time';
  }

  @override
  String get adminSlotLength => 'مدة الموعد';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'المجموع: $count موعد',
      zero: 'لا مواعيد',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'أول موعد يجب أن يكون بعد إغلاق التسجيل.';

  @override
  String adminMaxSlots(int max) {
    return 'الحد الأقصى $max موعد في النافذة.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count أخرى';
  }

  @override
  String get adminRegistrationOpened => 'فُتح التسجيل';

  @override
  String get adminOpenAndPublish => 'افتح التسجيل وانشر بصمة الرقم السري';

  @override
  String get plansNameFree => 'أساسي';

  @override
  String get plansNameFair => 'عادل';

  @override
  String get plansNameSeniority => 'أقدمية';

  @override
  String get plansTitle => 'الباقات والأسعار';

  @override
  String get plansHero =>
      'الجهة هي من تدفع ثمن الباقة. التسجيل مجاني دائمًا للعملاء.';

  @override
  String plansCurrentIs(String plan) {
    return 'الباقة الحالية: $plan';
  }

  @override
  String get plansCurrent => 'الباقة الحالية';

  @override
  String get plansUpgrade => 'ترقية';

  @override
  String get plansChoose => 'اختيار';

  @override
  String plansUpgraded(String plan) {
    return 'أصبحت جهتك على باقة $plan';
  }

  @override
  String get plansFreePrice => 'مجانًا';

  @override
  String plansPerMonth(String price) {
    return '$price / شهريًا';
  }

  @override
  String get plansSuitsFree =>
      'للأماكن التي نادرًا ما يتجاوز فيها الطلب عدد المواعيد: الأسبقية لمن يأتي أولًا.';

  @override
  String get plansSuitsFair =>
      'للأماكن المزدحمة التي يتسابق فيها الناس على المواعيد: قرعة عادلة قابلة للتحقق تنهي السباق والبوتات.';

  @override
  String get plansSuitsSeniority =>
      'للمواعيد النادرة التي يخسر فيها البعض مرارًا: من انتظر أطول يحصل على دور مضمون.';

  @override
  String get plansFeatFifo => 'الأسبقية لمن يسجّل أولًا';

  @override
  String get plansFeatOneEntry => 'تسجيل واحد لكل هوية';

  @override
  String get plansFeatSlotOwner => 'الموعد مربوط بصاحبه ويُتحقق منه عند الشباك';

  @override
  String get plansFeatReassign => 'إعادة توزيع المواعيد الملغاة تلقائيًا';

  @override
  String get plansFeatLottery => 'قرعة: لا سباق في ثانية الافتتاح';

  @override
  String get plansFeatWeighted => 'قرعة مرجّحة (فرص أكثر للفئات ذات الأولوية)';

  @override
  String get plansFeatVerifiable => 'سحب قابل للتحقق من أي شخص';

  @override
  String get plansFeatNoSprint => 'لا ركض في ثانية فتح التسجيل';

  @override
  String get plansFeatBots => 'البوتات لها تسجيل واحد فقط مثل الجميع';

  @override
  String get plansFeatSeniority =>
      'قرعة بأقدمية الانتظار: بعد N خسارات متتالية موعد مضمون';

  @override
  String get plansFeatNoShow => 'حظر من لا يحضر لمدة 14 يومًا';

  @override
  String get plansCompareTitle => 'مقارنة عادلة';

  @override
  String get plansRowPrice => 'تسجيل مجاني للعملاء';

  @override
  String get plansRowOneEntry => 'تسجيل واحد لكل شخص';

  @override
  String get plansRowNoRace => 'لا سباق على الثانية الأولى';

  @override
  String get plansRowBots => 'لا أفضلية للبوتات';

  @override
  String get plansRowVerifiable => 'يمكن التحقق من النتيجة';

  @override
  String get plansRowPriority => 'يكافئ من انتظر';

  @override
  String get plansRowLosers => 'موعد مضمون بعد خسارات متكررة';

  @override
  String get plansRowNoShow => 'عقوبة لمن لا يحضر';

  @override
  String get plansCompareLegend =>
      '✓ متاح · ◐ جزئيًا (القرعة المرجّحة تعطي فرصًا أكثر لا ضمانًا) · ✗ غير متاح';

  @override
  String get plansNote =>
      'التسجيل مجاني دائمًا للعملاء. تتجدد الاشتراكات شهريًا عبر Google Play ويمكن إلغاؤها في أي وقت.';

  @override
  String get plansTestMode => 'وضع تجريبي: لا دفع حقيقي';

  @override
  String get adminPlanTitle => 'الباقة';

  @override
  String get adminPlanHelp =>
      'باقتك تحدد طرق التوزيع التي يمكن لخدماتك استخدامها.';

  @override
  String get adminPlansButton => 'الباقات والأسعار';

  @override
  String adminNeedsPlan(String plan) {
    return 'تحتاج باقة $plan';
  }

  @override
  String get adminSeniorTitle => 'أقدمية الانتظار';

  @override
  String get adminSeniorAfter => 'عدد الخسارات قبل الموعد المضمون';

  @override
  String get adminSeniorAfterHelp =>
      'من خسر هذا العدد من السحوبات المتتالية يحصل على موعد أولًا (2–10).';

  @override
  String get adminSeniorShare => 'أقصى نسبة مضمونة من المواعيد %';

  @override
  String get adminSeniorShareHelp => 'الباقي يُسحب بالقرعة كالمعتاد (10–100).';

  @override
  String get adminSeniorDays => 'أيام قبل انتهاء احتساب الخسارات';

  @override
  String get adminSeniorDaysHelp => 'الخسارات الأقدم لا تُحتسب (7–365).';

  @override
  String get adminSeniorNoShow =>
      'من لا يحضر موعده يُحظر 14 يومًا؛ يسجّل الموظفون الغياب عند الشباك.';

  @override
  String get adminSeniorNeedsId =>
      'مطلوب في وضع الأقدمية لتُحتسب الخسارات للشخص نفسه.';

  @override
  String adminNumberRange(int min, int max) {
    return 'أدخل عددًا صحيحًا من $min إلى $max';
  }

  @override
  String get aboutPlansTitle => 'الباقات';

  @override
  String get aboutPlansBody =>
      'تختار الجهات باقتها؛ والتسجيل مجاني دائمًا للعملاء.';

  @override
  String get aboutPlanFree => 'الأسبقية لمن يأتي أولًا.';

  @override
  String get aboutPlanFair =>
      'شهريًا: قرعة، قرعة مرجّحة، سحب قابل للتحقق، بلا سباق، وتسجيل واحد للبوتات.';

  @override
  String get aboutPlanSeniority =>
      'شهريًا: كل ما في الباقة العادلة مع موعد مضمون بعد خسارات متكررة وحظر لمن لا يحضر.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'أقدمية الانتظار: من خسر $after قرعات متتالية يحصل على موعد مضمون هذه المرة. حتى $share% من المواعيد تذهب للأطول انتظارًا، والباقي بالقرعة.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'انتظرت $n جولة.',
      few: 'انتظرت $n جولات.',
      two: 'انتظرت جولتين.',
      one: 'انتظرت جولة واحدة.',
      zero: 'لم تخسر أي قرعة بعد.',
    );
    return '$_temp0 بعد $after خسارات متتالية يصبح موعدك مضمونًا.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n من $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'أنت مؤهل لموعد مضمون في هذه الجولة (حتى $share% من المواعيد تذهب للأطول انتظارًا).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أقدمية · انتظر $n جولة',
      few: 'أقدمية · انتظر $n جولات',
      two: 'أقدمية · انتظر جولتين',
      one: 'أقدمية · انتظر جولة',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'الصفوف المعلَّمة بالأقدمية تُرتَّب أولًا (الأكثر خسارات أولًا)، ثم الجميع حسب نتيجة القرعة. والتحقق يعيد حساب ذلك أيضًا.';

  @override
  String get counterMarkNoShow => 'تسجيل عدم حضور';

  @override
  String get counterNoShowTitle => 'تسجيل عدم الحضور؟';

  @override
  String get counterNoShowBody =>
      'استخدم هذا فقط إذا لم يحضر الشخص. في نظام الأقدمية سيُمنع من هذه الخدمة لمدة 14 يومًا.';

  @override
  String get counterNoShowDone => 'تم تسجيل عدم الحضور';

  @override
  String get counterNoShowFailed => 'لا يوجد موعد مطابق لتسجيله';
}
