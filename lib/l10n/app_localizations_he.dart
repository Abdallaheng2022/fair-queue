// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appName => 'תור הוגן';

  @override
  String get notConfigured =>
      'לגרסה הזו אין כתובת שרת.\nיש לבנות מחדש עם SUPABASE_URL ו-SUPABASE_ANON_KEY.';

  @override
  String get copy => 'העתקה';

  @override
  String get copied => 'הועתק';

  @override
  String get retry => 'נסו שוב';

  @override
  String get cancel => 'ביטול';

  @override
  String get confirm => 'אישור';

  @override
  String get language => 'שפה';

  @override
  String get systemLanguage => 'שפת המכשיר';

  @override
  String get modeLottery => 'הגרלה';

  @override
  String get modeWeighted => 'הגרלה משוקללת';

  @override
  String get modeFifo => 'כל הקודם זוכה';

  @override
  String get modeLotteryHelp =>
      'כולם נרשמים במהלך תקופה, ואז מתקיימת הגרלה שכל אחד יכול לאמת. זמן ההרשמה לא משנה.';

  @override
  String get modeWeightedHelp =>
      'כמו ההגרלה, אבל מי שהפסיד בחלונות קודמים מקבל סיכוי גדול יותר (עד פי 5).';

  @override
  String get modeFifoHelp =>
      'מי שנרשם ראשון מקבל את התור הראשון. מתאים כשיש מספיק תורים לכולם.';

  @override
  String get errNotAllowed => 'אין לך הרשאה לפעולה הזו.';

  @override
  String get errWindowClosed => 'חלון ההרשמה סגור.';

  @override
  String get errWindowOpen =>
      'לשירות הזה כבר יש חלון פתוח. יש לבצע קודם את ההגרלה שלו.';

  @override
  String get errUserNotFound =>
      'אין משתמש עם האימייל הזה. עליו להתחבר לאפליקציה פעם אחת קודם.';

  @override
  String get errInvalidInput => 'נתונים לא תקינים. בדקו את השדות.';

  @override
  String get errSignIn => 'יש להתחבר קודם.';

  @override
  String get errSlugTaken => 'קוד הארגון הזה תפוס. בחרו קוד אחר.';

  @override
  String get errSlugFormat =>
      'קוד: אותיות אנגליות קטנות, ספרות ומקפים, 3 עד 30 תווים.';

  @override
  String get errLogin => 'אימייל או סיסמה שגויים.';

  @override
  String get errOffline => 'אין חיבור לאינטרנט.';

  @override
  String errGeneric(String details) {
    return 'משהו השתבש: $details';
  }

  @override
  String get modeSeniority => 'הגרלה עם ותק המתנה';

  @override
  String get modeSeniorityHelp =>
      'הגרלה, אבל מי שהפסיד כמה פעמים ברצף מקבל תור מובטח בפעם הבאה. אף אחד לא מחכה לנצח.';

  @override
  String get errPlanRequired =>
      'שיטת ההקצאה הזו לא כלולה בתוכנית של הארגון. שדרגו קודם את התוכנית.';

  @override
  String get errNoShowPenalty =>
      'לא הגעתם לתור האחרון שלכם, ולכן לא ניתן להירשם לשירות הזה למשך כמה ימים.';

  @override
  String get errIdRequired =>
      'מצב הוותק דורש שדה מזהה (למשל תעודת זהות) כדי שכל אדם ייספר פעם אחת.';

  @override
  String get errPlanLimit =>
      'הגעת למגבלת התוכנית שלך. שדרג את התוכנית כדי להוסיף עוד.';

  @override
  String get plansNameBusiness => 'עסקים';

  @override
  String get plansSuitsBusiness =>
      'למרכזים גדולים שמשרתים אלפי לקוחות בכל חודש.';

  @override
  String plansMonthly(String n) {
    return 'עד $n הרשמות בחודש';
  }

  @override
  String get plansMonthlyUnlimited => 'הרשמות ללא הגבלה';

  @override
  String get plansVolumeNote =>
      'המחיר עוקב אחרי הגודל שלך: כשהלקוחות עוברים את התוכנית, עוברים לתוכנית הבאה. אף לקוח לא נדחה.';

  @override
  String usageOf(String used, String limit) {
    return 'החודש: $used מתוך $limit הרשמות';
  }

  @override
  String usageUnlimited(String used) {
    return 'החודש: $used הרשמות';
  }

  @override
  String get usageNear =>
      'השתמשת ברוב התוכנית החודש. שדרג כדי להמשיך לפתוח חלונות.';

  @override
  String usageGrace(String date) {
    return 'עברת את מגבלת התוכנית. לקוחות עדיין יכולים להירשם, ואפשר לפתוח חלונות חדשים עד $date. אחר כך יש לשדרג.';
  }

  @override
  String get usageBlocked =>
      'עברת את מגבלת התוכנית. שדרג כדי לפתוח חלונות חדשים. חלונות פתוחים ותורים קיימים לא מושפעים.';

  @override
  String get errStoreUnavailable =>
      'Google Play לא זמין במכשיר הזה. התקן או עדכן את Google Play ונסה שוב.';

  @override
  String get homeNavEntries => 'תורים';

  @override
  String get homeNavOrgs => 'ארגונים';

  @override
  String get homeNavAbout => 'אודות';

  @override
  String get aboutDeleteAccount => 'מחיקת החשבון שלי';

  @override
  String get aboutDeleteTitle => 'למחוק את החשבון?';

  @override
  String get aboutDeleteBody =>
      'החשבון וההרשמות שלך יימחקו לצמיתות, יחד עם כל ארגון שבו אתה המנהל היחיד. אי אפשר לבטל זאת.';

  @override
  String get authTagline =>
      'תורים בלי מרוץ ובלי מתווכים, לכל ארגון שקובע תורים ללקוחות.';

  @override
  String get authConfirmSent =>
      'שלחנו קישור אישור לאימייל שלך. פתחו אותו בטלפון הזה והאפליקציה תחבר אותך.';

  @override
  String get authEmail => 'אימייל';

  @override
  String get authEmailInvalid => 'אימייל לא תקין';

  @override
  String get authPassword => 'סיסמה';

  @override
  String authPasswordShort(int count) {
    return 'לפחות $count תווים';
  }

  @override
  String get authSignUp => 'יצירת חשבון';

  @override
  String get authSignIn => 'התחברות';

  @override
  String get authHaveAccount => 'יש לי חשבון: התחברות';

  @override
  String get authNoAccount => 'אין לי חשבון: יצירת חשבון';

  @override
  String get homeTabExplore => 'חיפוש';

  @override
  String get homeTabEntries => 'התורים שלי';

  @override
  String get homeTabOrgs => 'הארגונים שלי';

  @override
  String get homeTabAbout => 'אודות';

  @override
  String get homeExploreTitle => 'מציאת ארגון';

  @override
  String get homeExploreHero =>
      'שלום! הזינו קוד של ארגון כדי לראות את השירותים שלו ולהירשם.';

  @override
  String get homeEnterCode => 'הזינו את קוד הארגון';

  @override
  String get homeEnterCodeHelp =>
      'הארגון נותן לך קוד כמו clinic-sami, או קוד QR לסריקה.';

  @override
  String get homeOpen => 'פתיחה';

  @override
  String get homeExploreNote =>
      'אפליקציה כללית לכל ארגון, שימושית במיוחד כשהביקוש עולה על מספר התורים. פרטים ב\"אודות\".';

  @override
  String get homeEntriesHero => 'כל התורים שנרשמת אליהם והתוצאה שלהם.';

  @override
  String get homeEntriesEmpty => 'עדיין לא נרשמת לאף תור.';

  @override
  String get homeStatusCancelled => 'בוטל';

  @override
  String homeStatusRegistered(String time) {
    return 'רשום · הגרלה $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'התור שלך: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'רשימת המתנה · המקום שלך $rank';
  }

  @override
  String get homeOrgsHero => 'ארגונים שאת/ה מנהל/ת או עובד/ת בהם.';

  @override
  String get homeRoleAdmin => 'מנהל';

  @override
  String get homeRoleStaff => 'צוות';

  @override
  String get homeOrgsEmpty =>
      'אינך מנהל/ת אף ארגון. אם את/ה קובע/ת תורים ללקוחות, צרו ארגון משלכם.';

  @override
  String get homeCreateOrg => 'יצירת ארגון חדש';

  @override
  String get aboutHero => 'תורים הוגנים: בלי מרוץ, בלי בוטים, בלי מתווכים.';

  @override
  String get aboutWhoTitle => 'למי מיועדת האפליקציה?';

  @override
  String get aboutWhoBody =>
      'לכל ארגון שקובע תורים ללקוחות: מרפאה, אוניברסיטה, מרכז הדרכה, חנות, משרד שירות או רשות ממשלתית.';

  @override
  String get aboutWhereTitle => 'איפה היא עוזרת הכי הרבה?';

  @override
  String get aboutWhereBody =>
      'כשהביקוש עולה על מספר התורים, אנשים מתחרים בשנייה הראשונה, בוטים חוטפים תורים ומתווכים מוכרים אותם מחדש:';

  @override
  String get aboutWhereList =>
      '• רופא שתפוס לחודשים\n• הרשמה לקורסים עם מקומות מוגבלים\n• השקת מוצר במהדורה מוגבלת\n• שירות ציבורי עמוס';

  @override
  String get aboutWhenNotTitle => 'מתי לא צריך אותה?';

  @override
  String get aboutWhenNotBody =>
      'אם יש מספיק תורים לכולם, כל אפליקציית הזמנות רגילה תספיק. אפשר גם לבחור כאן \"כל הקודם זוכה\" וזה יעבוד כמו הזמנה רגילה.';

  @override
  String get aboutHowTitle => 'איך זה עובד?';

  @override
  String get aboutHowBody =>
      '1. הארגון פותח חלון הרשמה ומפרסם טביעת אצבע של מספר סודי לפני תחילת ההרשמה.\n2. כל אחד נרשם פעם אחת, בכל זמן במהלך החלון. מהירות לא עוזרת.\n3. אחרי הסגירה מתבצעת ההגרלה והסוד נחשף, כך שכל אחד יכול לחזור על החישוב בטלפון שלו ולקבל את אותה תוצאה.\n4. תור שייך לבעליו ואי אפשר להעביר אותו. אם הוא מבוטל, הוא עובר אוטומטית לבא בתור.';

  @override
  String get aboutFairTitle => 'למה לא כל הקודם זוכה? האם ההגרלה הוגנת?';

  @override
  String get aboutFairBody =>
      '• כשיש פחות תורים ממבקשים, כל הקודם זוכה מתגמל בוטים, אינטרנט מהיר יותר ומתווכים שחוטפים כל תור בשנייה הראשונה ומוכרים אותו מחדש.\n• בהגרלה, לכל מי שנרשם לפני המועד האחרון יש בדיוק אותו סיכוי. הרשמה מוקדמת לא מרוויחה דבר והרשמה מאוחרת לא מפסידה דבר; המועד האחרון פומבי.\n• במצב משוקלל, מי שהפסידו בעבר מקבלים סיכויים נוספים, עד פי 5.\n• כל אחד יכול לאמת את ההגרלה בעצמו.\n• אם יש מספיק תורים לכולם, הארגון יכול לבחור \"כל הקודם זוכה\".';

  @override
  String get aboutSignOut => 'התנתקות';

  @override
  String get orgTitle => 'ארגון';

  @override
  String get orgNotFound => 'אין ארגון עם הקוד הזה.';

  @override
  String get orgYouAdmin => 'את/ה מנהל/ת את הארגון הזה';

  @override
  String get orgYouStaff => 'את/ה עובד/ת בארגון הזה';

  @override
  String get orgManage => 'ניהול הארגון והשירותים';

  @override
  String get orgNoServices => 'עדיין אין שירותים.';

  @override
  String get orgNoWindow => 'אין חלון הרשמה כרגע';

  @override
  String orgDrawn(String slots) {
    return 'ההגרלה בוצעה · $slots תורים';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'ההרשמה פתוחה עד $time · $slots תורים · $count רשומים';
  }

  @override
  String get orgClosed => 'ההרשמה הסתיימה · ממתינים להגרלה';

  @override
  String get orgOpen => 'פתוח';

  @override
  String get orgClosedChip => 'סגור';

  @override
  String get winTitle => 'תורים';

  @override
  String get winDrawn => 'ההגרלה בוצעה';

  @override
  String get winOpen => 'ההרשמה פתוחה';

  @override
  String get winClosed => 'ההרשמה סגורה';

  @override
  String winClosesAt(String time) {
    return 'ההרשמה נסגרת: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'ההרשמה נסגרה: $time';
  }

  @override
  String get winCommitLabel =>
      'טביעת האצבע של המספר הסודי, שפורסמה לפני ההרשמה';

  @override
  String get winCloseAndAssign => 'סגירת ההרשמה וחלוקת התורים';

  @override
  String get winCloseAndDraw => 'סגירת ההרשמה וביצוע ההגרלה';

  @override
  String get winDrawConfirmTitle => 'לבצע את ההגרלה?';

  @override
  String get winDrawConfirmBody => 'ההרשמה תיסגר מיד. לא ניתן לבטל פעולה זו.';

  @override
  String get winDrawDone => 'ההגרלה הושלמה';

  @override
  String get winCounterCheck => 'בדיקה בדלפק';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'החשבון הזה או $idLabel כבר רשום. הרשמה אחת לאדם.';
  }

  @override
  String get winIdentifier => 'מזהה';

  @override
  String get winClosedNotRegistered => 'ההרשמה סגורה. לא נרשמת בחלון הזה.';

  @override
  String get winRegisterOnce => 'נרשמים פעם אחת';

  @override
  String get winNoRush => 'אין צורך למהר: הנרשם הראשון שווה לאחרון.';

  @override
  String get winFullName => 'שם מלא';

  @override
  String get winEnterName => 'הזינו את שמכם';

  @override
  String get winIdentHelper =>
      'נשמר כטביעת אצבע מוצפנת, לא כמספר. יבקשו אותו ממך בדלפק.';

  @override
  String winEnterIdent(String idLabel) {
    return 'הזינו $idLabel';
  }

  @override
  String get winRegister => 'הרשמה';

  @override
  String get winYouCancelled => 'ביטלת את ההרשמה שלך בחלון הזה.';

  @override
  String get winCancelConfirmTitle => 'לבטל את ההרשמה?';

  @override
  String get winCancelLoseSlot =>
      'התור שלך יעבור לבא בתור ולא ניתן יהיה לשחזר אותו.';

  @override
  String get winCancelNoDraw => 'לא תשתתף/י בהגרלה.';

  @override
  String get winCancelled => 'בוטל';

  @override
  String get winCancelMine => 'ביטול ההרשמה שלי';

  @override
  String get winYouAreRegistered => 'את/ה רשום/ה';

  @override
  String winDrawAfter(String time) {
    return 'ההגרלה מתבצעת אחרי $time. חזרו אז כדי לראות את התוצאה.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'יש לך $count סיכויים כי לא זכית בחלונות קודמים.',
      two: 'יש לך 2 סיכויים כי לא זכית בחלונות קודמים.',
      one: 'יש לך סיכוי אחד',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'את/ה ברשימת ההמתנה';

  @override
  String winWaitlistRank(int rank) {
    return 'המקום שלך הוא $rank. אם מישהו לפניך מבטל, התור שלו עובר אליך אוטומטית.';
  }

  @override
  String get winYouGotSlot => 'יש לך תור';

  @override
  String get winShowCode =>
      'הציגו את הקוד הזה בדלפק. לא ניתן להעביר אותו לאחר.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'הציגו את הקוד הזה יחד עם $idLabel בדלפק. לא ניתן להעביר אותו לאחר.';
  }

  @override
  String get winStatAttempts => 'בקשות שנשלחו';

  @override
  String get winStatRegistered => 'רשומים';

  @override
  String get winStatRejected => 'כפילויות שנדחו';

  @override
  String get winStatSlots => 'תורים זמינים';

  @override
  String get winBoardTitle => 'תוצאה פומבית';

  @override
  String get winBoardHint =>
      'לחיצה ארוכה על שם מבטלת את התור שלו (למשל אם לא הגיע).';

  @override
  String get winBoardEmpty => 'אף אחד לא נרשם.';

  @override
  String get winStatusCancelled => 'בוטל';

  @override
  String get winStatusWaitlist => 'רשימת המתנה';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סיכויים',
      two: '2 סיכויים',
      one: 'סיכוי אחד',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'את/ה';

  @override
  String winCancelEntryTitle(String name) {
    return 'לבטל את התור של $name?';
  }

  @override
  String get winCancelEntryBody => 'הוא יעבור לבא בתור.';

  @override
  String get winVerifyBadCommit =>
      'המספר הסודי לא תואם לטביעת האצבע שפורסמה לפני ההרשמה.';

  @override
  String get winVerifyOk =>
      'המספר הסודי תואם לטביעת האצבע, והסדר שחושב בטלפון שלך זהה בדיוק לסדר שפורסם.';

  @override
  String get winVerifyBadOrder =>
      'המספר הסודי נכון, אבל הסדר שפורסם לא תואם לחישוב!';

  @override
  String get winVerifyTitle => 'אל תסמכו על אף אחד: בדקו בעצמכם';

  @override
  String get winVerifyBody =>
      'זה המספר הסודי שנחשף אחרי ההגרלה. הטלפון שלך מחשב ממנו את הסדר בלי לשאול את השרת.';

  @override
  String get winVerifyButton => 'חישוב מחדש בטלפון שלי';

  @override
  String get counterTitle => 'בדיקה בדלפק';

  @override
  String get counterCode => 'קוד התור';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel שהוצג';
  }

  @override
  String get counterCheck => 'בדיקה';

  @override
  String get counterValid => 'תור תקף';

  @override
  String get counterNoMatch =>
      'אין התאמה: הקוד שגוי, בוטל או לא שייך לאדם הזה.';

  @override
  String get adminNewOrg => 'ארגון חדש';

  @override
  String get adminNewOrgIntro =>
      'האפליקציה מתאימה לכל ארגון שקובע תורים. היא עוזרת הכי הרבה כשהביקוש לתורים שלך עולה על מה שאפשר לשרת: ההגרלה מסיימת את המרוץ, את ההזמנות בבוטים ואת מכירת התורים מחדש.';

  @override
  String get adminOrgDetails => 'פרטי הארגון';

  @override
  String get adminOrgName => 'שם הארגון';

  @override
  String get adminOrgNameHint => 'המרפאה של ד\"ר סאמי';

  @override
  String get adminEnterName => 'הזינו את השם';

  @override
  String get adminShareCode => 'קוד שיתוף';

  @override
  String get adminShareCodeHelper => 'הלקוחות מקלידים את הקוד הזה';

  @override
  String get adminSlugInvalid => 'אותיות אנגליות קטנות, ספרות ומקפים (3–30)';

  @override
  String get adminShortDescOptional => 'תיאור קצר (אופציונלי)';

  @override
  String get adminCreate => 'יצירה';

  @override
  String get adminShareTitle => 'שתפו את הארגון שלכם עם לקוחות';

  @override
  String get adminShareHint => 'הלקוחות מקלידים את הקוד הזה ב\"מציאת ארגון\".';

  @override
  String get adminServices => 'שירותים';

  @override
  String get adminNoServices => 'עדיין אין שירותים';

  @override
  String get adminEdit => 'עריכה';

  @override
  String get adminOpenWindowTooltip => 'פתיחת חלון הרשמה';

  @override
  String get adminAddService => 'הוספת שירות';

  @override
  String get adminTeam => 'צוות';

  @override
  String get adminTeamHelp =>
      'הצוות בודק תורים בדלפק ומבטל את מי שלא הגיע. המנהלים מנהלים הכול. על האדם להתחבר לאפליקציה פעם אחת לפני שאפשר להוסיף אותו.';

  @override
  String get adminEmail => 'אימייל';

  @override
  String get adminRoleStaff => 'צוות';

  @override
  String get adminRoleAdmin => 'מנהל';

  @override
  String get adminRoleCustomer => 'לקוח';

  @override
  String get adminAdded => 'נוסף';

  @override
  String get adminAdd => 'הוספה';

  @override
  String get adminNewService => 'שירות חדש';

  @override
  String get adminEditService => 'עריכת שירות';

  @override
  String get adminServiceDetails => 'פרטי השירות';

  @override
  String get adminServiceName => 'שם השירות';

  @override
  String get adminServiceNameHint => 'ביקור ראשון';

  @override
  String get adminBranchOptional => 'סניף או מיקום (אופציונלי)';

  @override
  String get adminDescOptional => 'תיאור (אופציונלי)';

  @override
  String get adminAllocationMode => 'איך מחולקים התורים';

  @override
  String get adminPreventDuplicates => 'מניעת הרשמה כפולה';

  @override
  String get adminPreventDuplicatesHelp =>
      'תמיד: הרשמה אחת לכל חשבון. אפשר גם לדרוש מספר שנבדק בדלפק, כדי שאדם אחד לא יוכל להירשם עם כמה חשבונות.';

  @override
  String get adminRequireId => 'לבקש מהלקוח מספר מזהה';

  @override
  String get adminFieldName => 'שם השדה';

  @override
  String get adminFieldNameHint => 'תעודת זהות, מספר תיק, מספר סטודנט…';

  @override
  String get adminEnterFieldName => 'הזינו את שם השדה';

  @override
  String get adminSave => 'שמירה';

  @override
  String get adminSaved => 'נשמר';

  @override
  String adminWindowTitle(String name) {
    return 'חלון: $name';
  }

  @override
  String get adminWhenCloses => 'מתי ההרשמה נסגרת?';

  @override
  String get adminFifoCloseHint => 'אפשר גם לחלק תורים מוקדם יותר מדף החלון.';

  @override
  String get adminLotteryCloseHint =>
      'לאחר מכן לחצו על \"ביצוע ההגרלה\" בדף החלון. אפשר גם לבצע אותה מוקדם.';

  @override
  String get adminSlotsToHandOut => 'תורים לחלוקה';

  @override
  String adminFromDay(String date) {
    return 'מ-$date';
  }

  @override
  String get adminDaysCount => 'מספר ימים';

  @override
  String adminFromTime(String time) {
    return 'מ-$time';
  }

  @override
  String adminToTime(String time) {
    return 'עד $time';
  }

  @override
  String get adminSlotLength => 'אורך התור';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: '2 דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'סה\"כ: $count תורים',
      two: 'סה\"כ: 2 תורים',
      one: 'סה\"כ: תור אחד',
      zero: 'אין תורים',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'התור הראשון חייב להיות אחרי סגירת ההרשמה.';

  @override
  String adminMaxSlots(int max) {
    return 'לכל היותר $max תורים לחלון.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count נוספים';
  }

  @override
  String get adminRegistrationOpened => 'ההרשמה נפתחה';

  @override
  String get adminOpenAndPublish => 'פתיחת ההרשמה ופרסום טביעת האצבע של הסוד';

  @override
  String get plansNameFree => 'חינם';

  @override
  String get plansNameFair => 'הוגן';

  @override
  String get plansNameSeniority => 'ותק';

  @override
  String get plansTitle => 'תוכניות ומחירים';

  @override
  String get plansHero => 'הארגון משלם על התוכנית. הלקוחות תמיד נרשמים בחינם.';

  @override
  String plansCurrentIs(String plan) {
    return 'התוכנית הנוכחית: $plan';
  }

  @override
  String get plansCurrent => 'התוכנית הנוכחית';

  @override
  String get plansUpgrade => 'שדרוג';

  @override
  String get plansChoose => 'בחירה';

  @override
  String plansUpgraded(String plan) {
    return 'הארגון שלכם נמצא עכשיו בתוכנית $plan';
  }

  @override
  String get plansFreePrice => 'חינם';

  @override
  String plansPerMonth(String price) {
    return '$price לחודש';
  }

  @override
  String get plansSuitsFree =>
      'למקומות שבהם הביקוש רק לעתים רחוקות עולה על מספר התורים: כל הקודם זוכה.';

  @override
  String get plansSuitsFair =>
      'למקומות עמוסים שבהם אנשים מתחרים על תורים: הגרלה הוגנת וניתנת לבדיקה מסיימת את המרוץ ואת הבוטים.';

  @override
  String get plansSuitsSeniority =>
      'לתורים מעטים שבהם יש מי שמפסיד שוב ושוב: מי שחיכה הכי הרבה מקבל תור מובטח.';

  @override
  String get plansFeatFifo => 'כל הקודם זוכה';

  @override
  String get plansFeatOneEntry => 'רישום אחד לכל מזהה';

  @override
  String get plansFeatSlotOwner => 'התור צמוד לבעליו ונבדק בדלפק';

  @override
  String get plansFeatReassign => 'תורים שבוטלו מוקצים מחדש אוטומטית';

  @override
  String get plansFeatLottery => 'הגרלה: בלי מרוץ בשנייה הראשונה';

  @override
  String get plansFeatWeighted =>
      'הגרלה משוקללת (לקבוצות עדיפות יש יותר סיכויים)';

  @override
  String get plansFeatVerifiable => 'הגרלה שכל אחד יכול לבדוק';

  @override
  String get plansFeatNoSprint => 'בלי ספרינט בשנייה שבה ההרשמה נפתחת';

  @override
  String get plansFeatBots => 'לבוטים יש רק רישום אחד, כמו לכולם';

  @override
  String get plansFeatSeniority =>
      'הגרלה עם ותק המתנה: אחרי N הפסדים ברצף, תור מובטח';

  @override
  String get plansFeatNoShow => 'מי שלא מגיע נחסם ל-14 יום';

  @override
  String get plansCompareTitle => 'השוואה הוגנת';

  @override
  String get plansRowPrice => 'הרשמה חינם ללקוחות';

  @override
  String get plansRowOneEntry => 'רישום אחד לכל אדם';

  @override
  String get plansRowNoRace => 'בלי מרוץ על השנייה הראשונה';

  @override
  String get plansRowBots => 'לבוטים אין יתרון';

  @override
  String get plansRowVerifiable => 'ניתן לבדוק את התוצאה';

  @override
  String get plansRowPriority => 'מתגמל את מי שחיכה';

  @override
  String get plansRowLosers => 'תור מובטח אחרי הפסדים חוזרים';

  @override
  String get plansRowNoShow => 'עונש על אי-הגעה';

  @override
  String get plansCompareLegend =>
      '✓ כלול · ◐ חלקית (הגרלה משוקללת נותנת יותר סיכויים, לא הבטחה) · ✗ לא כלול';

  @override
  String get plansNote =>
      'הלקוחות תמיד נרשמים בחינם. המינויים מתחדשים מדי חודש דרך Google Play וניתן לבטלם בכל עת.';

  @override
  String get plansTestMode => 'מצב בדיקה: ללא תשלום אמיתי';

  @override
  String get adminPlanTitle => 'תוכנית';

  @override
  String get adminPlanHelp =>
      'התוכנית קובעת באילו שיטות הקצאה השירותים שלכם יכולים להשתמש.';

  @override
  String get adminPlansButton => 'תוכניות ומחירים';

  @override
  String adminNeedsPlan(String plan) {
    return 'דורש $plan';
  }

  @override
  String get adminSeniorTitle => 'ותק המתנה';

  @override
  String get adminSeniorAfter => 'הפסדים עד לתור מובטח';

  @override
  String get adminSeniorAfterHelp =>
      'מי שהפסיד כמה הגרלות כאלה ברצף מקבל תור ראשון (2–10).';

  @override
  String get adminSeniorShare => 'אחוז מקסימלי של תורים מובטחים';

  @override
  String get adminSeniorShareHelp => 'השאר מוגרלים כרגיל (10–100).';

  @override
  String get adminSeniorDays => 'ימים עד שההפסדים פגים';

  @override
  String get adminSeniorDaysHelp => 'הפסדים ישנים יותר כבר לא נספרים (7–365).';

  @override
  String get adminSeniorNoShow =>
      'מי שמפספס את התור שלו נחסם ל-14 יום; הצוות מסמן אי-הגעה בדלפק.';

  @override
  String get adminSeniorNeedsId => 'נדרש עבור ותק, כדי שההפסדים ילוו את האדם.';

  @override
  String adminNumberRange(int min, int max) {
    return 'הזינו מספר שלם בין $min ל-$max';
  }

  @override
  String get aboutPlansTitle => 'תוכניות';

  @override
  String get aboutPlansBody =>
      'ארגונים בוחרים תוכנית; הלקוחות תמיד נרשמים בחינם.';

  @override
  String get aboutPlanFree => 'כל הקודם זוכה.';

  @override
  String get aboutPlanFair =>
      'לחודש: הגרלה, הגרלה משוקללת, הגרלה ניתנת לבדיקה, בלי מרוץ, לבוטים רישום אחד.';

  @override
  String get aboutPlanSeniority =>
      'לחודש: כל מה שיש בהוגן, ובנוסף תור מובטח אחרי הפסדים חוזרים וחסימה למי שלא מגיע.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'ותק המתנה: כל מי שהפסיד $after הגרלות ברצף מקבל הפעם תור מובטח. עד $share% מהתורים הולכים למי שמחכים הכי הרבה זמן, והשאר בהגרלה.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'חיכיתם $n סבבים.',
      two: 'חיכיתם שני סבבים.',
      one: 'חיכיתם סבב אחד.',
      zero: 'עוד לא הפסדתם באף הגרלה.',
    );
    return '$_temp0 אחרי $after הפסדים ברצף, התור שלכם מובטח.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n מתוך $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'אתם זכאים לתור מובטח בסבב הזה (עד $share% מהתורים הולכים למי שמחכים הכי הרבה זמן).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ותק · חיכה $n סבבים',
      two: 'ותק · חיכה שני סבבים',
      one: 'ותק · חיכה סבב אחד',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'שורות המסומנות ותק מדורגות ראשונות (הכי הרבה הפסדים קודם), ואחריהן כל השאר לפי ציון ההגרלה. הבדיקה מחשבת גם את זה מחדש.';

  @override
  String get counterMarkNoShow => 'סימון כלא הגיע';

  @override
  String get counterNoShowTitle => 'לסמן כלא הגיע?';

  @override
  String get counterNoShowBody =>
      'השתמשו בזה רק אם האדם לא הגיע. במצב ותק הוא ייחסם מהשירות הזה ל-14 יום.';

  @override
  String get counterNoShowDone => 'סומן כלא הגיע';

  @override
  String get counterNoShowFailed => 'אין תור תואם לסימון';
}
