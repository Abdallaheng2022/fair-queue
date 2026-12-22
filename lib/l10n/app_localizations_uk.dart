// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Чесна черга';

  @override
  String get notConfigured =>
      'У цій збірці немає адреси сервера.\nЗберіть знову з SUPABASE_URL і SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Копіювати';

  @override
  String get copied => 'Скопійовано';

  @override
  String get retry => 'Спробувати ще';

  @override
  String get cancel => 'Скасувати';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get language => 'Мова';

  @override
  String get systemLanguage => 'Мова пристрою';

  @override
  String get modeLottery => 'Жеребкування';

  @override
  String get modeWeighted => 'Зважене жеребкування';

  @override
  String get modeFifo => 'Хто перший, той і отримує';

  @override
  String get modeLotteryHelp =>
      'Усі реєструються протягом періоду, потім жеребкування, яке може перевірити будь-хто. Час реєстрації не має значення.';

  @override
  String get modeWeightedHelp =>
      'Як жеребкування, але ті, хто програв у попередніх вікнах, мають більший шанс (до 5 разів).';

  @override
  String get modeFifoHelp =>
      'Хто зареєструвався першим, отримує перший слот. Підходить, коли слотів вистачає на всіх.';

  @override
  String get errNotAllowed => 'У вас немає дозволу на цю дію.';

  @override
  String get errWindowClosed => 'Вікно реєстрації закрито.';

  @override
  String get errWindowOpen =>
      'Ця послуга вже має відкрите вікно. Спершу проведіть його жеребкування.';

  @override
  String get errUserNotFound =>
      'Немає користувача з цією поштою. Він має спершу хоча б раз увійти в застосунок.';

  @override
  String get errInvalidInput => 'Неправильні дані. Перевірте поля.';

  @override
  String get errSignIn => 'Спершу увійдіть.';

  @override
  String get errSlugTaken => 'Цей код організації зайнятий. Виберіть інший.';

  @override
  String get errSlugFormat =>
      'Код: малі латинські літери, цифри й дефіси, від 3 до 30 символів.';

  @override
  String get errLogin => 'Неправильна пошта або пароль.';

  @override
  String get errOffline => 'Немає з\'єднання з інтернетом.';

  @override
  String errGeneric(String details) {
    return 'Щось пішло не так: $details';
  }

  @override
  String get modeSeniority => 'Жеребкування зі стажем очікування';

  @override
  String get modeSeniorityHelp =>
      'Жеребкування, але той, хто програв кілька разів поспіль, наступного разу отримує гарантований слот. Ніхто не чекає вічно.';

  @override
  String get errPlanRequired =>
      'Цього режиму розподілу немає в тарифі вашої організації. Спершу оновіть тариф.';

  @override
  String get errNoShowPenalty =>
      'Ви пропустили свій останній запис, тому кілька днів не можете реєструватися на цю послугу.';

  @override
  String get errIdRequired =>
      'Режим стажу потребує поля ідентифікатора (наприклад, номер паспорта), щоб кожну людину враховувати один раз.';

  @override
  String get errPlanLimit =>
      'Ви досягли ліміту вашого тарифу. Підвищте тариф, щоб додати більше.';

  @override
  String get plansNameBusiness => 'Бізнес';

  @override
  String get plansSuitsBusiness =>
      'Для великих центрів, які обслуговують тисячі клієнтів щомісяця.';

  @override
  String plansMonthly(String n) {
    return 'До $n записів на місяць';
  }

  @override
  String get plansMonthlyUnlimited => 'Необмежена кількість записів';

  @override
  String get plansVolumeNote =>
      'Ціна зростає разом із вами: коли клієнтів більше за тариф, ви переходите на наступний. Клієнтам ніколи не відмовляють.';

  @override
  String usageOf(String used, String limit) {
    return 'Цього місяця: $used з $limit записів';
  }

  @override
  String usageUnlimited(String used) {
    return 'Цього місяця: $used записів';
  }

  @override
  String get usageNear =>
      'Цього місяця ви використали більшу частину тарифу. Підвищте тариф, щоб і далі відкривати вікна.';

  @override
  String usageGrace(String date) {
    return 'Ви перевищили ліміт тарифу. Клієнти й далі можуть записуватися, а ви можете відкривати нові вікна до $date. Потім підвищте тариф.';
  }

  @override
  String get usageBlocked =>
      'Ви перевищили ліміт тарифу. Підвищте тариф, щоб відкривати нові вікна. Відкриті вікна та записи не змінюються.';

  @override
  String get errStoreUnavailable =>
      'Google Play недоступний на цьому пристрої. Встановіть або оновіть Google Play і спробуйте ще раз.';

  @override
  String get homeNavEntries => 'Записи';

  @override
  String get homeNavOrgs => 'Організації';

  @override
  String get homeNavAbout => 'Про нас';

  @override
  String get aboutDeleteAccount => 'Видалити мій акаунт';

  @override
  String get aboutDeleteTitle => 'Видалити акаунт?';

  @override
  String get aboutDeleteBody =>
      'Ваш акаунт і записи буде видалено назавжди, а також усі організації, де ви єдиний адміністратор. Це не можна скасувати.';

  @override
  String get authTagline =>
      'Записи без гонитви й перекупників — для будь-якої організації, що приймає клієнтів.';

  @override
  String get authConfirmSent =>
      'Ми надіслали посилання для підтвердження на вашу пошту. Відкрийте його на цьому телефоні, і застосунок увійде автоматично.';

  @override
  String get authEmail => 'Пошта';

  @override
  String get authEmailInvalid => 'Неправильна пошта';

  @override
  String get authPassword => 'Пароль';

  @override
  String authPasswordShort(int count) {
    return 'Щонайменше $count символів';
  }

  @override
  String get authSignUp => 'Створити акаунт';

  @override
  String get authSignIn => 'Увійти';

  @override
  String get authHaveAccount => 'Маю акаунт: увійти';

  @override
  String get authNoAccount => 'Ще немає акаунта: створити';

  @override
  String get homeTabExplore => 'Пошук';

  @override
  String get homeTabEntries => 'Мої записи';

  @override
  String get homeTabOrgs => 'Мої організації';

  @override
  String get homeTabAbout => 'Про застосунок';

  @override
  String get homeExploreTitle => 'Знайти організацію';

  @override
  String get homeExploreHero =>
      'Вітаємо! Введіть код організації, щоб побачити її послуги й зареєструватися.';

  @override
  String get homeEnterCode => 'Введіть код організації';

  @override
  String get homeEnterCodeHelp =>
      'Організація дає вам код на кшталт clinic-sami або QR-код для сканування.';

  @override
  String get homeOpen => 'Відкрити';

  @override
  String get homeExploreNote =>
      'Застосунок для будь-якої організації, найкорисніший, коли попит перевищує кількість слотів. Деталі в розділі «Про застосунок».';

  @override
  String get homeEntriesHero =>
      'Усі записи, на які ви реєструвалися, та їхні результати.';

  @override
  String get homeEntriesEmpty => 'Ви ще не реєструвалися на жоден запис.';

  @override
  String get homeStatusCancelled => 'Скасовано';

  @override
  String homeStatusRegistered(String time) {
    return 'Зареєстровано · жеребкування $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Ваш запис: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Список очікування · ваше місце $rank';
  }

  @override
  String get homeOrgsHero => 'Організації, якими ви керуєте або де працюєте.';

  @override
  String get homeRoleAdmin => 'Адміністратор';

  @override
  String get homeRoleStaff => 'Працівник';

  @override
  String get homeOrgsEmpty =>
      'Ви не керуєте жодною організацією. Якщо ви записуєте клієнтів, створіть свою.';

  @override
  String get homeCreateOrg => 'Створити нову організацію';

  @override
  String get aboutHero => 'Чесні записи: без гонитви, ботів і перекупників.';

  @override
  String get aboutWhoTitle => 'Для кого цей застосунок?';

  @override
  String get aboutWhoBody =>
      'Для будь-якої організації, що записує клієнтів: клініки, університету, навчального центру, магазину, сервісного офісу чи державної установи.';

  @override
  String get aboutWhereTitle => 'Де він найкорисніший?';

  @override
  String get aboutWhereBody =>
      'Коли попит перевищує кількість слотів, люди змагаються в першу секунду, боти захоплюють слоти, а перекупники їх перепродують:';

  @override
  String get aboutWhereList =>
      '• Лікар, до якого запис на місяці вперед\n• Запис на курси з обмеженими місцями\n• Обмежений випуск товару\n• Переповнена державна послуга';

  @override
  String get aboutWhenNotTitle => 'Коли він вам не потрібен?';

  @override
  String get aboutWhenNotBody =>
      'Якщо слотів вистачає на всіх, підійде будь-який звичайний застосунок для запису. Тут також можна вибрати «Хто перший, той і отримує», і все працюватиме як звичайний запис.';

  @override
  String get aboutHowTitle => 'Як це працює?';

  @override
  String get aboutHowBody =>
      '1. Організація відкриває вікно реєстрації та публікує відбиток секретного числа ще до початку реєстрації.\n2. Кожен реєструється один раз у будь-який момент вікна. Швидкість не допомагає.\n3. Після закриття проводиться жеребкування і розкривається секрет, тож будь-хто може повторити обчислення на своєму телефоні й отримати той самий результат.\n4. Запис належить власнику і не передається. Якщо його скасовано, він автоматично переходить до наступного в черзі.';

  @override
  String get aboutFairTitle => 'Чому не «хто перший»? Чи чесне жеребкування?';

  @override
  String get aboutFairBody =>
      '• Коли слотів менше, ніж охочих, «хто перший» винагороджує ботів, швидший інтернет і перекупників, які захоплюють усі слоти в першу секунду й перепродують їх.\n• У жеребкуванні кожен, хто зареєструвався до дедлайну, має абсолютно однаковий шанс. Рання реєстрація нічого не дає, а пізня нічого не забирає; дедлайн публічний.\n• У зваженому режимі ті, хто програв раніше, отримують додаткові шанси, до 5 разів.\n• Будь-хто може сам перевірити жеребкування.\n• Якщо слотів вистачає на всіх, організація може вибрати «Хто перший, той і отримує».';

  @override
  String get aboutSignOut => 'Вийти';

  @override
  String get orgTitle => 'Організація';

  @override
  String get orgNotFound => 'Немає організації з цим кодом.';

  @override
  String get orgYouAdmin => 'Ви керуєте цією організацією';

  @override
  String get orgYouStaff => 'Ви працюєте в цій організації';

  @override
  String get orgManage => 'Керувати організацією та послугами';

  @override
  String get orgNoServices => 'Ще немає послуг.';

  @override
  String get orgNoWindow => 'Зараз немає вікна реєстрації';

  @override
  String orgDrawn(String slots) {
    return 'Жеребкування проведено · слотів: $slots';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Реєстрація відкрита до $time · слотів: $slots · зареєстровано: $count';
  }

  @override
  String get orgClosed => 'Реєстрацію завершено · очікується жеребкування';

  @override
  String get orgOpen => 'Відкрито';

  @override
  String get orgClosedChip => 'Закрито';

  @override
  String get winTitle => 'Записи';

  @override
  String get winDrawn => 'Жеребкування проведено';

  @override
  String get winOpen => 'Реєстрація відкрита';

  @override
  String get winClosed => 'Реєстрація закрита';

  @override
  String winClosesAt(String time) {
    return 'Реєстрація закривається: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Реєстрацію закрито: $time';
  }

  @override
  String get winCommitLabel =>
      'Відбиток секретного числа, опублікований до реєстрації';

  @override
  String get winCloseAndAssign => 'Закрити реєстрацію й розподілити слоти';

  @override
  String get winCloseAndDraw => 'Закрити реєстрацію й провести жеребкування';

  @override
  String get winDrawConfirmTitle => 'Провести жеребкування?';

  @override
  String get winDrawConfirmBody =>
      'Реєстрацію буде негайно закрито. Цю дію не можна скасувати.';

  @override
  String get winDrawDone => 'Жеребкування завершено';

  @override
  String get winCounterCheck => 'Перевірка на стійці';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Цей акаунт або $idLabel уже зареєстровано. Одна реєстрація на людину.';
  }

  @override
  String get winIdentifier => 'ідентифікатор';

  @override
  String get winClosedNotRegistered =>
      'Реєстрацію закрито. Ви не реєструвалися в цьому вікні.';

  @override
  String get winRegisterOnce => 'Зареєструйтеся один раз';

  @override
  String get winNoRush =>
      'Не поспішайте: перший зареєстрований рівний останньому.';

  @override
  String get winFullName => 'Повне ім\'я';

  @override
  String get winEnterName => 'Введіть ваше ім\'я';

  @override
  String get winIdentHelper =>
      'Зберігається як зашифрований відбиток, а не як номер. Його запитають на стійці.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Введіть $idLabel';
  }

  @override
  String get winRegister => 'Зареєструватися';

  @override
  String get winYouCancelled => 'Ви скасували реєстрацію в цьому вікні.';

  @override
  String get winCancelConfirmTitle => 'Скасувати реєстрацію?';

  @override
  String get winCancelLoseSlot =>
      'Ваш слот перейде до наступного в черзі, і його не можна буде повернути.';

  @override
  String get winCancelNoDraw => 'Ви не візьмете участі в жеребкуванні.';

  @override
  String get winCancelled => 'Скасовано';

  @override
  String get winCancelMine => 'Скасувати мою реєстрацію';

  @override
  String get winYouAreRegistered => 'Ви зареєстровані';

  @override
  String winDrawAfter(String time) {
    return 'Жеребкування відбудеться після $time. Поверніться тоді, щоб побачити результат.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У вас $count шансу, бо ви не виграли в попередніх вікнах.',
      many: 'У вас $count шансів, бо ви не виграли в попередніх вікнах.',
      few: 'У вас $count шанси, бо ви не виграли в попередніх вікнах.',
      one: 'У вас $count шанс, бо ви не виграли в попередніх вікнах.',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Ви в списку очікування';

  @override
  String winWaitlistRank(int rank) {
    return 'Ваше місце — $rank. Якщо хтось попереду скасує, його слот автоматично перейде до вас.';
  }

  @override
  String get winYouGotSlot => 'У вас є запис';

  @override
  String get winShowCode =>
      'Покажіть цей код на стійці. Його не можна передати іншій людині.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Покажіть цей код разом із $idLabel на стійці. Його не можна передати іншій людині.';
  }

  @override
  String get winStatAttempts => 'Надіслано запитів';

  @override
  String get winStatRegistered => 'Зареєстровано';

  @override
  String get winStatRejected => 'Відхилено дублікатів';

  @override
  String get winStatSlots => 'Доступні слоти';

  @override
  String get winBoardTitle => 'Публічний результат';

  @override
  String get winBoardHint =>
      'Довго натисніть на ім\'я, щоб скасувати запис (наприклад, неявка).';

  @override
  String get winBoardEmpty => 'Ніхто не зареєструвався.';

  @override
  String get winStatusCancelled => 'Скасовано';

  @override
  String get winStatusWaitlist => 'Список очікування';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шансу',
      many: '$count шансів',
      few: '$count шанси',
      one: '$count шанс',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Ви';

  @override
  String winCancelEntryTitle(String name) {
    return 'Скасувати запис $name?';
  }

  @override
  String get winCancelEntryBody => 'Він перейде до наступного в черзі.';

  @override
  String get winVerifyBadCommit =>
      'Секретне число не збігається з відбитком, опублікованим до реєстрації.';

  @override
  String get winVerifyOk =>
      'Секретне число збігається з відбитком, а порядок, обчислений на вашому телефоні, точно збігається з опублікованим.';

  @override
  String get winVerifyBadOrder =>
      'Секретне число правильне, але опублікований порядок не збігається з обчисленням!';

  @override
  String get winVerifyTitle => 'Не довіряйте нікому: перевірте самі';

  @override
  String get winVerifyBody =>
      'Це секретне число, розкрите після жеребкування. Ваш телефон обчислює з нього порядок, не звертаючись до сервера.';

  @override
  String get winVerifyButton => 'Перерахувати на моєму телефоні';

  @override
  String get counterTitle => 'Перевірка на стійці';

  @override
  String get counterCode => 'Код запису';

  @override
  String counterShownIdent(String idLabel) {
    return 'Показаний $idLabel';
  }

  @override
  String get counterCheck => 'Перевірити';

  @override
  String get counterValid => 'Дійсний запис';

  @override
  String get counterNoMatch =>
      'Не збігається: код неправильний, скасований або не належить цій людині.';

  @override
  String get adminNewOrg => 'Нова організація';

  @override
  String get adminNewOrgIntro =>
      'Застосунок підходить для будь-якої організації, що призначає записи. Найбільше він допомагає, коли попит на ваші слоти перевищує ваші можливості: жеребкування припиняє гонитву, бронювання ботами й перепродаж слотів.';

  @override
  String get adminOrgDetails => 'Дані організації';

  @override
  String get adminOrgName => 'Назва організації';

  @override
  String get adminOrgNameHint => 'Клініка доктора Самі';

  @override
  String get adminEnterName => 'Введіть назву';

  @override
  String get adminShareCode => 'Код для поширення';

  @override
  String get adminShareCodeHelper => 'Клієнти вводять цей код';

  @override
  String get adminSlugInvalid => 'Малі латинські літери, цифри й дефіси (3–30)';

  @override
  String get adminShortDescOptional => 'Короткий опис (необов\'язково)';

  @override
  String get adminCreate => 'Створити';

  @override
  String get adminShareTitle => 'Поділіться організацією з клієнтами';

  @override
  String get adminShareHint =>
      'Клієнти вводять цей код у розділі «Знайти організацію».';

  @override
  String get adminServices => 'Послуги';

  @override
  String get adminNoServices => 'Ще немає послуг';

  @override
  String get adminEdit => 'Редагувати';

  @override
  String get adminOpenWindowTooltip => 'Відкрити вікно реєстрації';

  @override
  String get adminAddService => 'Додати послугу';

  @override
  String get adminTeam => 'Команда';

  @override
  String get adminTeamHelp =>
      'Працівники перевіряють записи на стійці й скасовують неявки. Адміністратори керують усім. Людина має хоча б раз увійти в застосунок, перш ніж її можна додати.';

  @override
  String get adminEmail => 'Пошта';

  @override
  String get adminRoleStaff => 'Працівник';

  @override
  String get adminRoleAdmin => 'Адмін';

  @override
  String get adminRoleCustomer => 'Клієнт';

  @override
  String get adminAdded => 'Додано';

  @override
  String get adminAdd => 'Додати';

  @override
  String get adminNewService => 'Нова послуга';

  @override
  String get adminEditService => 'Редагувати послугу';

  @override
  String get adminServiceDetails => 'Дані послуги';

  @override
  String get adminServiceName => 'Назва послуги';

  @override
  String get adminServiceNameHint => 'Перший візит';

  @override
  String get adminBranchOptional => 'Філія або місце (необов\'язково)';

  @override
  String get adminDescOptional => 'Опис (необов\'язково)';

  @override
  String get adminAllocationMode => 'Як розподіляються слоти';

  @override
  String get adminPreventDuplicates => 'Запобігати повторній реєстрації';

  @override
  String get adminPreventDuplicatesHelp =>
      'Завжди: одна реєстрація на акаунт. Також можна вимагати номер, який перевіряють на стійці, щоб одна людина не реєструвалася з кількох акаунтів.';

  @override
  String get adminRequireId => 'Запитувати в клієнта номер документа';

  @override
  String get adminFieldName => 'Назва поля';

  @override
  String get adminFieldNameHint =>
      'Номер документа, номер картки, студентський номер…';

  @override
  String get adminEnterFieldName => 'Введіть назву поля';

  @override
  String get adminSave => 'Зберегти';

  @override
  String get adminSaved => 'Збережено';

  @override
  String adminWindowTitle(String name) {
    return 'Вікно: $name';
  }

  @override
  String get adminWhenCloses => 'Коли закривається реєстрація?';

  @override
  String get adminFifoCloseHint =>
      'Слоти також можна роздати раніше на сторінці вікна.';

  @override
  String get adminLotteryCloseHint =>
      'Потім натисніть «Провести жеребкування» на сторінці вікна. Його можна провести й раніше.';

  @override
  String get adminSlotsToHandOut => 'Слоти для розподілу';

  @override
  String adminFromDay(String date) {
    return 'З $date';
  }

  @override
  String get adminDaysCount => 'Кількість днів';

  @override
  String adminFromTime(String time) {
    return 'З $time';
  }

  @override
  String adminToTime(String time) {
    return 'До $time';
  }

  @override
  String get adminSlotLength => 'Тривалість слота';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилина',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усього: $count слота',
      many: 'Усього: $count слотів',
      few: 'Усього: $count слоти',
      one: 'Усього: $count слот',
      zero: 'Немає слотів',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Перший слот має бути після закриття реєстрації.';

  @override
  String adminMaxSlots(int max) {
    return 'Не більше $max слотів на вікно.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count ще';
  }

  @override
  String get adminRegistrationOpened => 'Реєстрацію відкрито';

  @override
  String get adminOpenAndPublish =>
      'Відкрити реєстрацію й опублікувати відбиток секрету';

  @override
  String get plansNameFree => 'Безкоштовний';

  @override
  String get plansNameFair => 'Чесний';

  @override
  String get plansNameSeniority => 'Стаж';

  @override
  String get plansTitle => 'Тарифи та ціни';

  @override
  String get plansHero =>
      'Тариф оплачує організація. Клієнти завжди реєструються безкоштовно.';

  @override
  String plansCurrentIs(String plan) {
    return 'Поточний тариф: $plan';
  }

  @override
  String get plansCurrent => 'Поточний тариф';

  @override
  String get plansUpgrade => 'Оновити';

  @override
  String get plansChoose => 'Вибрати';

  @override
  String plansUpgraded(String plan) {
    return 'Ваша організація тепер на тарифі $plan';
  }

  @override
  String get plansFreePrice => 'Безкоштовно';

  @override
  String plansPerMonth(String price) {
    return '$price / місяць';
  }

  @override
  String get plansSuitsFree =>
      'Для місць, де попит рідко перевищує кількість слотів: хто перший, той і отримує.';

  @override
  String get plansSuitsFair =>
      'Для завантажених місць, де люди змагаються за слоти: чесне жеребкування, яке можна перевірити, зупиняє гонитву й ботів.';

  @override
  String get plansSuitsSeniority =>
      'Для дефіцитних слотів, коли деякі люди постійно програють: ті, хто чекав найдовше, отримують гарантовану чергу.';

  @override
  String get plansFeatFifo => 'Хто перший, той і отримує';

  @override
  String get plansFeatOneEntry => 'Одна заявка на ідентифікатор';

  @override
  String get plansFeatSlotOwner =>
      'Слот прив\'язаний до власника, перевіряється біля стійки';

  @override
  String get plansFeatReassign =>
      'Скасовані слоти автоматично перерозподіляються';

  @override
  String get plansFeatLottery => 'Жеребкування: жодної гонитви в першу секунду';

  @override
  String get plansFeatWeighted =>
      'Зважене жеребкування (пріоритетні групи мають більше шансів)';

  @override
  String get plansFeatVerifiable => 'Жеребкування, яке може перевірити кожен';

  @override
  String get plansFeatNoSprint =>
      'Жодного спринту в секунду відкриття реєстрації';

  @override
  String get plansFeatBots => 'Боти отримують лише одну заявку, як і всі';

  @override
  String get plansFeatSeniority =>
      'Жеребкування зі стажем очікування: після N програшів поспіль — гарантований слот';

  @override
  String get plansFeatNoShow => 'Тих, хто не прийшов, блокують на 14 днів';

  @override
  String get plansCompareTitle => 'Чесне порівняння';

  @override
  String get plansRowPrice => 'Безкоштовна реєстрація для клієнтів';

  @override
  String get plansRowOneEntry => 'Одна заявка на людину';

  @override
  String get plansRowNoRace => 'Жодної гонитви за першу секунду';

  @override
  String get plansRowBots => 'Боти не мають переваги';

  @override
  String get plansRowVerifiable => 'Результат можна перевірити';

  @override
  String get plansRowPriority => 'Винагороджує тих, хто чекав';

  @override
  String get plansRowLosers => 'Гарантований слот після повторних програшів';

  @override
  String get plansRowNoShow => 'Покарання за неявку';

  @override
  String get plansCompareLegend =>
      '✓ включено · ◐ частково (зважене жеребкування дає більше шансів, а не гарантію) · ✗ не включено';

  @override
  String get plansNote =>
      'Клієнти завжди реєструються безкоштовно. Підписки поновлюються щомісяця через Google Play, їх можна скасувати будь-коли.';

  @override
  String get plansTestMode => 'Тестовий режим: без реальної оплати';

  @override
  String get adminPlanTitle => 'Тариф';

  @override
  String get adminPlanHelp =>
      'Тариф визначає, які режими розподілу можуть використовувати ваші послуги.';

  @override
  String get adminPlansButton => 'Тарифи та ціни';

  @override
  String adminNeedsPlan(String plan) {
    return 'потрібен $plan';
  }

  @override
  String get adminSeniorTitle => 'Стаж очікування';

  @override
  String get adminSeniorAfter => 'Програшів до гарантованого слота';

  @override
  String get adminSeniorAfterHelp =>
      'Хто програв стільки жеребкувань поспіль, отримує слот першим (2–10).';

  @override
  String get adminSeniorShare => 'Макс. % гарантованих слотів';

  @override
  String get adminSeniorShareHelp =>
      'Решта розігрується жеребкуванням як зазвичай (10–100).';

  @override
  String get adminSeniorDays => 'Днів до скасування програшів';

  @override
  String get adminSeniorDaysHelp =>
      'Старіші програші більше не враховуються (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Тих, хто пропустив свій слот, блокують на 14 днів; персонал позначає неявку біля стійки.';

  @override
  String get adminSeniorNeedsId =>
      'Обов\'язково для стажу, щоб програші залишалися за людиною.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Введіть ціле число від $min до $max';
  }

  @override
  String get aboutPlansTitle => 'Тарифи';

  @override
  String get aboutPlansBody =>
      'Організації вибирають тариф; клієнти завжди реєструються безкоштовно.';

  @override
  String get aboutPlanFree => 'хто перший, той і отримує.';

  @override
  String get aboutPlanFair =>
      'на місяць: жеребкування, зважене жеребкування, перевірюване жеребкування, без гонитви, боти отримують одну заявку.';

  @override
  String get aboutPlanSeniority =>
      'на місяць: усе з тарифу «Чесний», а також гарантований слот після повторних програшів і блокування за неявку.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Стаж очікування: кожен, хто програв $after жеребкувань поспіль, цього разу отримує гарантований слот. До $share% слотів отримують ті, хто чекав найдовше, решту — жеребкуванням.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ви чекали $n раунду.',
      many: 'Ви чекали $n раундів.',
      few: 'Ви чекали $n раунди.',
      one: 'Ви чекали $n раунд.',
      zero: 'Ви ще не програли жодного жеребкування.',
    );
    return '$_temp0 Після $after програшів поспіль ваш слот гарантовано.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n з $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Цього раунду ви маєте право на гарантований слот (до $share% слотів отримують ті, хто чекав найдовше).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Стаж · чекали $n раунду',
      many: 'Стаж · чекали $n раундів',
      few: 'Стаж · чекали $n раунди',
      one: 'Стаж · чекали $n раунд',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Рядки з позначкою «Стаж» стоять першими (спочатку ті, хто програв найбільше), далі всі інші за балом жеребкування. Перевірка також це перераховує.';

  @override
  String get counterMarkNoShow => 'Позначити неявку';

  @override
  String get counterNoShowTitle => 'Позначити неявку?';

  @override
  String get counterNoShowBody =>
      'Використовуйте лише якщо людина не прийшла. У режимі стажу її буде заблоковано для цієї послуги на 14 днів.';

  @override
  String get counterNoShowDone => 'Позначено як неявку';

  @override
  String get counterNoShowFailed => 'Немає відповідного запису для позначення';
}
