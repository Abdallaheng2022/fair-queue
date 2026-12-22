// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Честная очередь';

  @override
  String get notConfigured =>
      'В этой сборке нет адреса сервера.\nПересоберите с SUPABASE_URL и SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Копировать';

  @override
  String get copied => 'Скопировано';

  @override
  String get retry => 'Повторить';

  @override
  String get cancel => 'Отмена';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get language => 'Язык';

  @override
  String get systemLanguage => 'Язык устройства';

  @override
  String get modeLottery => 'Жеребьёвка';

  @override
  String get modeWeighted => 'Взвешенная жеребьёвка';

  @override
  String get modeFifo => 'В порядке очереди';

  @override
  String get modeLotteryHelp =>
      'Все записываются в течение периода, затем проводится жеребьёвка, которую может проверить любой. Время записи не важно.';

  @override
  String get modeWeightedHelp =>
      'Как жеребьёвка, но у тех, кто проиграл в прошлых наборах, шанс выше (до 5 раз).';

  @override
  String get modeFifoHelp =>
      'Кто записался первым, получает первое время. Подходит, когда мест хватает всем.';

  @override
  String get errNotAllowed => 'У вас нет прав на это действие.';

  @override
  String get errWindowClosed => 'Набор на запись закрыт.';

  @override
  String get errWindowOpen =>
      'У этой услуги уже есть открытый набор. Сначала проведите его жеребьёвку.';

  @override
  String get errUserNotFound =>
      'Нет пользователя с таким email. Сначала он должен один раз войти в приложение.';

  @override
  String get errInvalidInput => 'Неверные данные. Проверьте поля.';

  @override
  String get errSignIn => 'Сначала войдите.';

  @override
  String get errSlugTaken => 'Этот код организации занят. Выберите другой.';

  @override
  String get errSlugFormat =>
      'Код: строчные английские буквы, цифры и дефисы, от 3 до 30 символов.';

  @override
  String get errLogin => 'Неверный email или пароль.';

  @override
  String get errOffline => 'Нет подключения к интернету.';

  @override
  String errGeneric(String details) {
    return 'Что-то пошло не так: $details';
  }

  @override
  String get modeSeniority => 'Жеребьёвка с учётом ожидания';

  @override
  String get modeSeniorityHelp =>
      'Жеребьёвка, но тот, кто проиграл несколько раз подряд, в следующий раз получает гарантированное время. Никто не ждёт вечно.';

  @override
  String get errPlanRequired =>
      'Этот режим распределения не входит в тариф вашей организации. Сначала повысьте тариф.';

  @override
  String get errNoShowPenalty =>
      'Вы не пришли на прошлую запись, поэтому несколько дней не можете записываться на эту услугу.';

  @override
  String get errIdRequired =>
      'Режиму с учётом ожидания нужно поле документа (например, номер паспорта), чтобы каждый человек учитывался один раз.';

  @override
  String get errPlanLimit =>
      'Вы достигли лимита вашего тарифа. Повысьте тариф, чтобы добавить больше.';

  @override
  String get plansNameBusiness => 'Бизнес';

  @override
  String get plansSuitsBusiness =>
      'Для крупных центров, которые обслуживают тысячи клиентов в месяц.';

  @override
  String plansMonthly(String n) {
    return 'До $n записей в месяц';
  }

  @override
  String get plansMonthlyUnlimited => 'Без ограничения записей';

  @override
  String get plansVolumeNote =>
      'Цена растёт вместе с вами: когда клиентов становится больше тарифа, вы переходите на следующий. Клиентам никогда не отказывают.';

  @override
  String usageOf(String used, String limit) {
    return 'В этом месяце: $used из $limit записей';
  }

  @override
  String usageUnlimited(String used) {
    return 'В этом месяце: $used записей';
  }

  @override
  String get usageNear =>
      'В этом месяце вы использовали большую часть тарифа. Повысьте тариф, чтобы продолжать открывать окна.';

  @override
  String usageGrace(String date) {
    return 'Вы превысили лимит тарифа. Клиенты по-прежнему могут записываться, а вы можете открывать новые окна до $date. Затем повысьте тариф.';
  }

  @override
  String get usageBlocked =>
      'Вы превысили лимит тарифа. Повысьте тариф, чтобы открывать новые окна. Открытые окна и записи не затрагиваются.';

  @override
  String get errStoreUnavailable =>
      'Google Play недоступен на этом устройстве. Установите или обновите Google Play и попробуйте снова.';

  @override
  String get homeNavEntries => 'Записи';

  @override
  String get homeNavOrgs => 'Организации';

  @override
  String get homeNavAbout => 'О нас';

  @override
  String get aboutDeleteAccount => 'Удалить мой аккаунт';

  @override
  String get aboutDeleteTitle => 'Удалить аккаунт?';

  @override
  String get aboutDeleteBody =>
      'Ваш аккаунт и записи будут удалены навсегда, а также все организации, где вы единственный администратор. Это нельзя отменить.';

  @override
  String get authTagline =>
      'Запись без гонки и перекупщиков для любой организации, принимающей клиентов.';

  @override
  String get authConfirmSent =>
      'Мы отправили ссылку для подтверждения на ваш email. Откройте её на этом телефоне, и приложение выполнит вход.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Неверный email';

  @override
  String get authPassword => 'Пароль';

  @override
  String authPasswordShort(int count) {
    return 'Не менее $count символов';
  }

  @override
  String get authSignUp => 'Создать аккаунт';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authHaveAccount => 'Есть аккаунт: войти';

  @override
  String get authNoAccount => 'Нет аккаунта: создать';

  @override
  String get homeTabExplore => 'Поиск';

  @override
  String get homeTabEntries => 'Мои записи';

  @override
  String get homeTabOrgs => 'Мои организации';

  @override
  String get homeTabAbout => 'О приложении';

  @override
  String get homeExploreTitle => 'Найти организацию';

  @override
  String get homeExploreHero =>
      'Здравствуйте! Введите код организации, чтобы увидеть её услуги и записаться.';

  @override
  String get homeEnterCode => 'Введите код организации';

  @override
  String get homeEnterCodeHelp =>
      'Организация даёт вам код вроде clinic-sami или QR-код для сканирования.';

  @override
  String get homeOpen => 'Открыть';

  @override
  String get homeExploreNote =>
      'Универсальное приложение для любой организации, особенно полезное, когда спрос превышает число мест. Подробнее в разделе «О приложении».';

  @override
  String get homeEntriesHero =>
      'Все записи, на которые вы зарегистрировались, и их результаты.';

  @override
  String get homeEntriesEmpty => 'Вы ещё ни на что не записались.';

  @override
  String get homeStatusCancelled => 'Отменено';

  @override
  String homeStatusRegistered(String time) {
    return 'Записаны · жеребьёвка $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Ваше время: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Лист ожидания · ваше место $rank';
  }

  @override
  String get homeOrgsHero =>
      'Организации, которыми вы управляете или в которых работаете.';

  @override
  String get homeRoleAdmin => 'Админ';

  @override
  String get homeRoleStaff => 'Сотрудник';

  @override
  String get homeOrgsEmpty =>
      'Вы не управляете ни одной организацией. Если вы записываете клиентов, создайте свою.';

  @override
  String get homeCreateOrg => 'Создать организацию';

  @override
  String get aboutHero =>
      'Честная запись: без гонки, без ботов, без перекупщиков.';

  @override
  String get aboutWhoTitle => 'Для кого это приложение?';

  @override
  String get aboutWhoBody =>
      'Для любой организации, которая записывает клиентов: клиники, университета, учебного центра, магазина, сервисного офиса или госучреждения.';

  @override
  String get aboutWhereTitle => 'Где оно полезнее всего?';

  @override
  String get aboutWhereBody =>
      'Когда спрос превышает число мест, люди соревнуются в первую секунду, боты захватывают места, а перекупщики их перепродают:';

  @override
  String get aboutWhereList =>
      '• Врач, к которому запись на месяцы вперёд\n• Запись на курсы с ограниченными местами\n• Выпуск товара ограниченным тиражом\n• Перегруженная госуслуга';

  @override
  String get aboutWhenNotTitle => 'Когда оно не нужно?';

  @override
  String get aboutWhenNotBody =>
      'Если мест хватает всем, подойдёт любое обычное приложение для записи. Здесь тоже можно выбрать «В порядке очереди», и всё будет работать как обычная запись.';

  @override
  String get aboutHowTitle => 'Как это работает?';

  @override
  String get aboutHowBody =>
      '1. Организация открывает набор и до начала записи публикует отпечаток секретного числа.\n2. Каждый записывается один раз в любое время в течение набора. Скорость не помогает.\n3. После закрытия проводится жеребьёвка и раскрывается секрет, поэтому любой может повторить расчёт на своём телефоне и получить тот же результат.\n4. Запись принадлежит владельцу и не передаётся. При отмене она автоматически переходит следующему в очереди.';

  @override
  String get aboutFairTitle =>
      'Почему не в порядке очереди? Честна ли жеребьёвка?';

  @override
  String get aboutFairBody =>
      '• Когда мест меньше, чем желающих, очередь вознаграждает ботов, быстрый интернет и перекупщиков, которые в первую секунду забирают всё и перепродают.\n• В жеребьёвке у всех, кто записался до срока, абсолютно равные шансы. Ранняя запись ничего не даёт, поздняя ничего не отнимает; срок публичный.\n• Во взвешенном режиме проигравшие ранее получают дополнительные шансы, до 5 раз.\n• Любой может проверить жеребьёвку сам.\n• Если мест хватает всем, организация может выбрать «В порядке очереди».';

  @override
  String get aboutSignOut => 'Выйти';

  @override
  String get orgTitle => 'Организация';

  @override
  String get orgNotFound => 'Нет организации с таким кодом.';

  @override
  String get orgYouAdmin => 'Вы управляете этой организацией';

  @override
  String get orgYouStaff => 'Вы работаете в этой организации';

  @override
  String get orgManage => 'Управлять организацией и услугами';

  @override
  String get orgNoServices => 'Услуг пока нет.';

  @override
  String get orgNoWindow => 'Сейчас нет открытого набора';

  @override
  String orgDrawn(String slots) {
    return 'Жеребьёвка проведена · мест: $slots';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Запись открыта до $time · мест: $slots · записано: $count';
  }

  @override
  String get orgClosed => 'Запись завершена · ожидается жеребьёвка';

  @override
  String get orgOpen => 'Открыто';

  @override
  String get orgClosedChip => 'Закрыто';

  @override
  String get winTitle => 'Записи';

  @override
  String get winDrawn => 'Жеребьёвка проведена';

  @override
  String get winOpen => 'Запись открыта';

  @override
  String get winClosed => 'Запись закрыта';

  @override
  String winClosesAt(String time) {
    return 'Запись закрывается: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Запись закрыта: $time';
  }

  @override
  String get winCommitLabel =>
      'Отпечаток секретного числа, опубликованный до начала записи';

  @override
  String get winCloseAndAssign => 'Закрыть запись и распределить места';

  @override
  String get winCloseAndDraw => 'Закрыть запись и провести жеребьёвку';

  @override
  String get winDrawConfirmTitle => 'Провести жеребьёвку?';

  @override
  String get winDrawConfirmBody =>
      'Запись будет сразу закрыта. Это нельзя отменить.';

  @override
  String get winDrawDone => 'Жеребьёвка завершена';

  @override
  String get winCounterCheck => 'Проверка у стойки';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Этот аккаунт или $idLabel уже записан. Одна запись на человека.';
  }

  @override
  String get winIdentifier => 'идентификатор';

  @override
  String get winClosedNotRegistered =>
      'Запись закрыта. Вы не записались в этот набор.';

  @override
  String get winRegisterOnce => 'Запишитесь один раз';

  @override
  String get winNoRush => 'Не спешите: первый записавшийся равен последнему.';

  @override
  String get winFullName => 'Полное имя';

  @override
  String get winEnterName => 'Введите ваше имя';

  @override
  String get winIdentHelper =>
      'Хранится как зашифрованный отпечаток, а не как номер. Его спросят у стойки.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Введите $idLabel';
  }

  @override
  String get winRegister => 'Записаться';

  @override
  String get winYouCancelled => 'Вы отменили запись в этом наборе.';

  @override
  String get winCancelConfirmTitle => 'Отменить запись?';

  @override
  String get winCancelLoseSlot =>
      'Ваше место перейдёт следующему в очереди, вернуть его нельзя.';

  @override
  String get winCancelNoDraw => 'Вы не будете участвовать в жеребьёвке.';

  @override
  String get winCancelled => 'Отменено';

  @override
  String get winCancelMine => 'Отменить мою запись';

  @override
  String get winYouAreRegistered => 'Вы записаны';

  @override
  String winDrawAfter(String time) {
    return 'Жеребьёвка пройдёт после $time. Загляните тогда, чтобы увидеть результат.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У вас $count шанса, так как вы не выиграли в прошлых наборах.',
      many: 'У вас $count шансов, так как вы не выиграли в прошлых наборах.',
      few: 'У вас $count шанса, так как вы не выиграли в прошлых наборах.',
      one: 'У вас $count шанс, так как вы не выиграли в прошлых наборах.',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Вы в листе ожидания';

  @override
  String winWaitlistRank(int rank) {
    return 'Ваше место: $rank. Если кто-то впереди отменит запись, его место автоматически перейдёт к вам.';
  }

  @override
  String get winYouGotSlot => 'У вас есть запись';

  @override
  String get winShowCode =>
      'Покажите этот код у стойки. Его нельзя передать другому.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Покажите этот код вместе с $idLabel у стойки. Его нельзя передать другому.';
  }

  @override
  String get winStatAttempts => 'Отправлено запросов';

  @override
  String get winStatRegistered => 'Записано';

  @override
  String get winStatRejected => 'Отклонено дублей';

  @override
  String get winStatSlots => 'Доступно мест';

  @override
  String get winBoardTitle => 'Публичный результат';

  @override
  String get winBoardHint =>
      'Нажмите и удерживайте имя, чтобы отменить запись (например, неявка).';

  @override
  String get winBoardEmpty => 'Никто не записался.';

  @override
  String get winStatusCancelled => 'Отменено';

  @override
  String get winStatusWaitlist => 'Лист ожидания';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шанса',
      many: '$count шансов',
      few: '$count шанса',
      one: '$count шанс',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Вы';

  @override
  String winCancelEntryTitle(String name) {
    return 'Отменить запись $name?';
  }

  @override
  String get winCancelEntryBody => 'Она перейдёт следующему в очереди.';

  @override
  String get winVerifyBadCommit =>
      'Секретное число не совпадает с отпечатком, опубликованным до начала записи.';

  @override
  String get winVerifyOk =>
      'Секретное число совпадает с отпечатком, а порядок, рассчитанный на вашем телефоне, точно совпадает с опубликованным.';

  @override
  String get winVerifyBadOrder =>
      'Секретное число верное, но опубликованный порядок не совпадает с расчётом!';

  @override
  String get winVerifyTitle => 'Не верьте никому: проверьте сами';

  @override
  String get winVerifyBody =>
      'Это секретное число, раскрытое после жеребьёвки. Ваш телефон рассчитывает по нему порядок, не обращаясь к серверу.';

  @override
  String get winVerifyButton => 'Пересчитать на моём телефоне';

  @override
  String get counterTitle => 'Проверка у стойки';

  @override
  String get counterCode => 'Код записи';

  @override
  String counterShownIdent(String idLabel) {
    return 'Предъявленный $idLabel';
  }

  @override
  String get counterCheck => 'Проверить';

  @override
  String get counterValid => 'Запись действительна';

  @override
  String get counterNoMatch =>
      'Нет совпадения: код неверный, отменён или не принадлежит этому человеку.';

  @override
  String get adminNewOrg => 'Новая организация';

  @override
  String get adminNewOrgIntro =>
      'Приложение подходит любой организации, которая ведёт запись. Больше всего оно помогает, когда спрос на ваши места превышает ваши возможности: жеребьёвка прекращает гонку, запись ботами и перепродажу мест.';

  @override
  String get adminOrgDetails => 'Данные организации';

  @override
  String get adminOrgName => 'Название организации';

  @override
  String get adminOrgNameHint => 'Клиника доктора Сами';

  @override
  String get adminEnterName => 'Введите название';

  @override
  String get adminShareCode => 'Код для клиентов';

  @override
  String get adminShareCodeHelper => 'Клиенты вводят этот код';

  @override
  String get adminSlugInvalid =>
      'Строчные английские буквы, цифры и дефисы (3–30)';

  @override
  String get adminShortDescOptional => 'Краткое описание (необязательно)';

  @override
  String get adminCreate => 'Создать';

  @override
  String get adminShareTitle => 'Поделитесь организацией с клиентами';

  @override
  String get adminShareHint =>
      'Клиенты вводят этот код в разделе «Найти организацию».';

  @override
  String get adminServices => 'Услуги';

  @override
  String get adminNoServices => 'Услуг пока нет';

  @override
  String get adminEdit => 'Изменить';

  @override
  String get adminOpenWindowTooltip => 'Открыть набор';

  @override
  String get adminAddService => 'Добавить услугу';

  @override
  String get adminTeam => 'Команда';

  @override
  String get adminTeamHelp =>
      'Сотрудники проверяют записи у стойки и отменяют неявки. Админы управляют всем. Перед добавлением человек должен один раз войти в приложение.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Сотрудник';

  @override
  String get adminRoleAdmin => 'Админ';

  @override
  String get adminRoleCustomer => 'Клиент';

  @override
  String get adminAdded => 'Добавлено';

  @override
  String get adminAdd => 'Добавить';

  @override
  String get adminNewService => 'Новая услуга';

  @override
  String get adminEditService => 'Изменить услугу';

  @override
  String get adminServiceDetails => 'Данные услуги';

  @override
  String get adminServiceName => 'Название услуги';

  @override
  String get adminServiceNameHint => 'Первичный приём';

  @override
  String get adminBranchOptional => 'Филиал или адрес (необязательно)';

  @override
  String get adminDescOptional => 'Описание (необязательно)';

  @override
  String get adminAllocationMode => 'Как распределяются места';

  @override
  String get adminPreventDuplicates => 'Запретить повторную запись';

  @override
  String get adminPreventDuplicatesHelp =>
      'Всегда: одна запись на аккаунт. Также можно требовать номер, который проверяется у стойки, чтобы один человек не записался с нескольких аккаунтов.';

  @override
  String get adminRequireId => 'Запрашивать у клиента номер документа';

  @override
  String get adminFieldName => 'Название поля';

  @override
  String get adminFieldNameHint =>
      'Номер паспорта, номер карты, студенческий номер…';

  @override
  String get adminEnterFieldName => 'Введите название поля';

  @override
  String get adminSave => 'Сохранить';

  @override
  String get adminSaved => 'Сохранено';

  @override
  String adminWindowTitle(String name) {
    return 'Набор: $name';
  }

  @override
  String get adminWhenCloses => 'Когда закрывается запись?';

  @override
  String get adminFifoCloseHint =>
      'Распределить места можно и раньше на странице набора.';

  @override
  String get adminLotteryCloseHint =>
      'Затем нажмите «Провести жеребьёвку» на странице набора. Можно провести и раньше.';

  @override
  String get adminSlotsToHandOut => 'Места для распределения';

  @override
  String adminFromDay(String date) {
    return 'С $date';
  }

  @override
  String get adminDaysCount => 'Количество дней';

  @override
  String adminFromTime(String time) {
    return 'С $time';
  }

  @override
  String adminToTime(String time) {
    return 'До $time';
  }

  @override
  String get adminSlotLength => 'Длительность приёма';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всего: $count места',
      many: 'Всего: $count мест',
      few: 'Всего: $count места',
      one: 'Всего: $count место',
      zero: 'Нет мест',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Первое время приёма должно быть после закрытия записи.';

  @override
  String adminMaxSlots(int max) {
    return 'Не более $max мест на набор.';
  }

  @override
  String adminMoreSlots(int count) {
    return 'ещё +$count';
  }

  @override
  String get adminRegistrationOpened => 'Запись открыта';

  @override
  String get adminOpenAndPublish =>
      'Открыть запись и опубликовать отпечаток секрета';

  @override
  String get plansNameFree => 'Бесплатный';

  @override
  String get plansNameFair => 'Честный';

  @override
  String get plansNameSeniority => 'Очерёдность';

  @override
  String get plansTitle => 'Тарифы и цены';

  @override
  String get plansHero =>
      'Тариф оплачивает организация. Клиенты всегда записываются бесплатно.';

  @override
  String plansCurrentIs(String plan) {
    return 'Текущий тариф: $plan';
  }

  @override
  String get plansCurrent => 'Текущий тариф';

  @override
  String get plansUpgrade => 'Повысить';

  @override
  String get plansChoose => 'Выбрать';

  @override
  String plansUpgraded(String plan) {
    return 'Ваша организация теперь на тарифе «$plan»';
  }

  @override
  String get plansFreePrice => 'Бесплатно';

  @override
  String plansPerMonth(String price) {
    return '$price / мес.';
  }

  @override
  String get plansSuitsFree =>
      'Для мест, где спрос редко превышает число записей: в порядке очереди.';

  @override
  String get plansSuitsFair =>
      'Для загруженных мест, где за записи идёт гонка: честная проверяемая жеребьёвка кладёт конец гонке и ботам.';

  @override
  String get plansSuitsSeniority =>
      'Для дефицитных записей, где кто-то постоянно проигрывает: дольше всех ждавшие получают гарантированную очередь.';

  @override
  String get plansFeatFifo => 'В порядке очереди';

  @override
  String get plansFeatOneEntry => 'Одна заявка на документ';

  @override
  String get plansFeatSlotOwner =>
      'Запись привязана к владельцу и проверяется у стойки';

  @override
  String get plansFeatReassign =>
      'Отменённые записи перераспределяются автоматически';

  @override
  String get plansFeatLottery => 'Жеребьёвка: никакой гонки в секунду открытия';

  @override
  String get plansFeatWeighted =>
      'Взвешенная жеребьёвка (у приоритетных групп больше шансов)';

  @override
  String get plansFeatVerifiable =>
      'Проверяемый розыгрыш, который может проверить любой';

  @override
  String get plansFeatNoSprint => 'Никакого рывка в секунду открытия записи';

  @override
  String get plansFeatBots => 'У ботов только одна заявка, как у всех';

  @override
  String get plansFeatSeniority =>
      'Жеребьёвка с учётом ожидания: после N проигрышей подряд — гарантированная запись';

  @override
  String get plansFeatNoShow => 'Неявившиеся блокируются на 14 дней';

  @override
  String get plansCompareTitle => 'Честное сравнение';

  @override
  String get plansRowPrice => 'Бесплатная запись для клиентов';

  @override
  String get plansRowOneEntry => 'Одна заявка на человека';

  @override
  String get plansRowNoRace => 'Нет гонки за первую секунду';

  @override
  String get plansRowBots => 'У ботов нет преимущества';

  @override
  String get plansRowVerifiable => 'Результат можно проверить';

  @override
  String get plansRowPriority => 'Вознаграждает тех, кто ждал';

  @override
  String get plansRowLosers =>
      'Гарантированная запись после повторных проигрышей';

  @override
  String get plansRowNoShow => 'Штраф за неявку';

  @override
  String get plansCompareLegend =>
      '✓ включено · ◐ частично (взвешенная жеребьёвка даёт больше шансов, но не гарантию) · ✗ не включено';

  @override
  String get plansNote =>
      'Клиенты всегда записываются бесплатно. Подписки продлеваются ежемесячно через Google Play, их можно отменить в любой момент.';

  @override
  String get plansTestMode => 'Тестовый режим: без реальной оплаты';

  @override
  String get adminPlanTitle => 'Тариф';

  @override
  String get adminPlanHelp =>
      'Тариф определяет, какие режимы распределения доступны вашим услугам.';

  @override
  String get adminPlansButton => 'Тарифы и цены';

  @override
  String adminNeedsPlan(String plan) {
    return 'нужен тариф «$plan»';
  }

  @override
  String get adminSeniorTitle => 'Учёт ожидания';

  @override
  String get adminSeniorAfter => 'Проигрышей до гарантированной записи';

  @override
  String get adminSeniorAfterHelp =>
      'Кто проиграл столько розыгрышей подряд, получает запись первым (2–10).';

  @override
  String get adminSeniorShare => 'Макс. % гарантированных записей';

  @override
  String get adminSeniorShareHelp =>
      'Остальные разыгрываются как обычно (10–100).';

  @override
  String get adminSeniorDays => 'Дней до сгорания проигрышей';

  @override
  String get adminSeniorDaysHelp =>
      'Более старые проигрыши не учитываются (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Кто не пришёл на свою запись, блокируется на 14 дней; сотрудники отмечают неявку у стойки.';

  @override
  String get adminSeniorNeedsId =>
      'Обязательно для учёта ожидания, чтобы проигрыши закреплялись за человеком.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Введите целое число от $min до $max';
  }

  @override
  String get aboutPlansTitle => 'Тарифы';

  @override
  String get aboutPlansBody =>
      'Организации выбирают тариф; клиенты всегда записываются бесплатно.';

  @override
  String get aboutPlanFree => 'в порядке очереди.';

  @override
  String get aboutPlanFair =>
      'в месяц: жеребьёвка, взвешенная жеребьёвка, проверяемый розыгрыш, без гонки, у ботов одна заявка.';

  @override
  String get aboutPlanSeniority =>
      'в месяц: всё из «Честного», плюс гарантированная запись после повторных проигрышей и блокировка за неявку.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Учёт ожидания: кто проиграл $after розыгрышей подряд, в этот раз получает гарантированную запись. До $share% записей достаётся тем, кто ждёт дольше всех, остальные — по жребию.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Вы ждали $n раунда.',
      many: 'Вы ждали $n раундов.',
      few: 'Вы ждали $n раунда.',
      one: 'Вы ждали $n раунд.',
      zero: 'Вы ещё не проигрывали розыгрыш.',
    );
    return '$_temp0 После $after проигрышей подряд ваша запись гарантирована.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n из $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'В этом раунде вам положена гарантированная запись (до $share% записей достаётся тем, кто ждёт дольше всех).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Очерёдность · ждал $n раунда',
      many: 'Очерёдность · ждал $n раундов',
      few: 'Очерёдность · ждал $n раунда',
      one: 'Очерёдность · ждал $n раунд',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Строки с отметкой «Очерёдность» идут первыми (больше проигрышей — выше), затем все остальные по баллу жеребьёвки. Проверка пересчитывает и это.';

  @override
  String get counterMarkNoShow => 'Отметить неявку';

  @override
  String get counterNoShowTitle => 'Отметить неявку?';

  @override
  String get counterNoShowBody =>
      'Используйте, только если человек не пришёл. В режиме учёта ожидания он будет заблокирован для этой услуги на 14 дней.';

  @override
  String get counterNoShowDone => 'Неявка отмечена';

  @override
  String get counterNoShowFailed => 'Нет подходящей записи для отметки';
}
