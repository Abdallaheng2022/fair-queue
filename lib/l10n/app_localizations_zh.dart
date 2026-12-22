// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '公平排队';

  @override
  String get notConfigured =>
      '此版本没有服务器地址。\n请使用 SUPABASE_URL 和 SUPABASE_ANON_KEY 重新构建。';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get retry => '重试';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get language => '语言';

  @override
  String get systemLanguage => '设备语言';

  @override
  String get modeLottery => '抽签';

  @override
  String get modeWeighted => '加权抽签';

  @override
  String get modeFifo => '先到先得';

  @override
  String get modeLotteryHelp => '所有人在一段时间内登记，然后进行任何人都可验证的抽签。登记时间早晚无关。';

  @override
  String get modeWeightedHelp => '与抽签相同，但在之前时段落选的人获得更大机会（最多 5 倍）。';

  @override
  String get modeFifoHelp => '先登记者先获得名额。适用于名额足够所有人时。';

  @override
  String get errNotAllowed => '你无权执行此操作。';

  @override
  String get errWindowClosed => '登记时段已关闭。';

  @override
  String get errWindowOpen => '此服务已有一个开放的时段。请先完成抽签。';

  @override
  String get errUserNotFound => '没有使用此邮箱的用户。对方须先登录一次应用。';

  @override
  String get errInvalidInput => '数据无效，请检查各字段。';

  @override
  String get errSignIn => '请先登录。';

  @override
  String get errSlugTaken => '此机构代码已被占用，请另选一个。';

  @override
  String get errSlugFormat => '代码：小写英文字母、数字和连字符，3 至 30 个字符。';

  @override
  String get errLogin => '邮箱或密码错误。';

  @override
  String get errOffline => '无网络连接。';

  @override
  String errGeneric(String details) {
    return '出错了：$details';
  }

  @override
  String get modeSeniority => '按等待资历抽签';

  @override
  String get modeSeniorityHelp => '依然抽签，但连续多次未中签的人下次可获得保证名额。没有人会无限期等待。';

  @override
  String get errPlanRequired => '此分配模式不在你机构的方案中。请先升级方案。';

  @override
  String get errNoShowPenalty => '你错过了上一次预约，因此几天内不能登记此服务。';

  @override
  String get errIdRequired => '资历模式需要一个证件号字段（如身份证号），以便每人只计一次。';

  @override
  String get errPlanLimit => '您已达到当前套餐的上限。请升级套餐以添加更多。';

  @override
  String get plansNameBusiness => '企业版';

  @override
  String get plansSuitsBusiness => '适合每月服务数千名客户的大型中心。';

  @override
  String plansMonthly(String n) {
    return '每月最多 $n 次登记';
  }

  @override
  String get plansMonthlyUnlimited => '不限登记次数';

  @override
  String get plansVolumeNote => '价格随规模变化：客户超出当前套餐时，升级到下一档即可。我们从不拒绝任何客户。';

  @override
  String usageOf(String used, String limit) {
    return '本月：$used / $limit 次登记';
  }

  @override
  String usageUnlimited(String used) {
    return '本月：$used 次登记';
  }

  @override
  String get usageNear => '本月套餐已用掉大部分。请升级套餐以继续开放登记窗口。';

  @override
  String usageGrace(String date) {
    return '已超出套餐上限。客户仍可登记，您在 $date 之前仍可开放新窗口，之后请升级套餐。';
  }

  @override
  String get usageBlocked => '已超出套餐上限。请升级套餐以开放新窗口。已开放的窗口和已有预约不受影响。';

  @override
  String get errStoreUnavailable =>
      '此设备上无法使用 Google Play。请安装或更新 Google Play 后重试。';

  @override
  String get homeNavEntries => '预约';

  @override
  String get homeNavOrgs => '机构';

  @override
  String get homeNavAbout => '关于';

  @override
  String get aboutDeleteAccount => '删除我的账户';

  @override
  String get aboutDeleteTitle => '删除账户？';

  @override
  String get aboutDeleteBody => '您的账户和登记将被永久删除，您作为唯一管理员的机构也会一并删除。此操作无法撤销。';

  @override
  String get authTagline => '预约不用抢、没有黄牛，适用于任何接待客户的机构。';

  @override
  String get authConfirmSent => '我们已向你的邮箱发送确认链接。在本手机上打开，应用即会为你登录。';

  @override
  String get authEmail => '邮箱';

  @override
  String get authEmailInvalid => '邮箱无效';

  @override
  String get authPassword => '密码';

  @override
  String authPasswordShort(int count) {
    return '至少 $count 个字符';
  }

  @override
  String get authSignUp => '创建账户';

  @override
  String get authSignIn => '登录';

  @override
  String get authHaveAccount => '已有账户：登录';

  @override
  String get authNoAccount => '还没有账户：立即创建';

  @override
  String get homeTabExplore => '查找';

  @override
  String get homeTabEntries => '我的预约';

  @override
  String get homeTabOrgs => '我的机构';

  @override
  String get homeTabAbout => '关于';

  @override
  String get homeExploreTitle => '查找机构';

  @override
  String get homeExploreHero => '你好！输入机构代码即可查看其服务并登记。';

  @override
  String get homeEnterCode => '输入机构代码';

  @override
  String get homeEnterCodeHelp => '机构会提供类似 clinic-sami 的代码，或可扫描的二维码（QR）。';

  @override
  String get homeOpen => '打开';

  @override
  String get homeExploreNote => '适用于任何机构的通用应用，在需求超过可用名额时最有用。详情见“关于”。';

  @override
  String get homeEntriesHero => '你登记过的所有预约及其结果。';

  @override
  String get homeEntriesEmpty => '你还没有登记任何预约。';

  @override
  String get homeStatusCancelled => '已取消';

  @override
  String homeStatusRegistered(String time) {
    return '已登记 · 抽签时间 $time';
  }

  @override
  String homeStatusSlot(String time) {
    return '你的预约：$time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return '候补名单 · 你排第 $rank 位';
  }

  @override
  String get homeOrgsHero => '你管理或任职的机构。';

  @override
  String get homeRoleAdmin => '管理员';

  @override
  String get homeRoleStaff => '工作人员';

  @override
  String get homeOrgsEmpty => '你没有管理任何机构。如果你为客户安排预约，请创建你的机构。';

  @override
  String get homeCreateOrg => '创建新机构';

  @override
  String get aboutHero => '公平预约：不用抢，没有机器人，没有黄牛。';

  @override
  String get aboutWhoTitle => '这个应用适合谁？';

  @override
  String get aboutWhoBody => '任何为客户安排预约的机构：诊所、大学、培训中心、商店、服务网点或政府机关。';

  @override
  String get aboutWhereTitle => '在哪些场景最有帮助？';

  @override
  String get aboutWhereBody => '当需求超过可用名额时，人们在第一秒疯抢，机器人抢走名额，黄牛再高价转卖：';

  @override
  String get aboutWhereList => '• 号源排到几个月后的医生\n• 名额有限的选课\n• 限量产品发售\n• 拥挤的公共服务';

  @override
  String get aboutWhenNotTitle => '什么时候不需要它？';

  @override
  String get aboutWhenNotBody =>
      '如果名额足够所有人，任何普通预约应用都可以。你也可以在这里选择“先到先得”，效果与普通预约相同。';

  @override
  String get aboutHowTitle => '它如何运作？';

  @override
  String get aboutHowBody =>
      '1. 机构开放登记时段，并在登记开始前公布一个秘密数字的指纹。\n2. 每个人在时段内任意时间登记一次。速度没有用。\n3. 关闭后进行抽签并公开秘密数字，任何人都能在自己手机上重新计算并得到相同结果。\n4. 预约归本人所有，不可转让。如被取消，会自动顺延给下一位。';

  @override
  String get aboutFairTitle => '为什么不先到先得？抽签公平吗？';

  @override
  String get aboutFairBody =>
      '• 当名额少于申请人时，先到先得只会让机器人、网速更快的人和黄牛占便宜，他们在第一秒抢光名额再转卖。\n• 抽签中，所有在截止前登记的人机会完全相同。早登记没有优势，晚登记也不吃亏；截止时间是公开的。\n• 在加权模式下，之前落选的人获得额外机会，最多 5 倍。\n• 任何人都能亲自验证抽签。\n• 如果名额足够所有人，机构可以选择“先到先得”。';

  @override
  String get aboutSignOut => '退出登录';

  @override
  String get orgTitle => '机构';

  @override
  String get orgNotFound => '没有使用此代码的机构。';

  @override
  String get orgYouAdmin => '你管理此机构';

  @override
  String get orgYouStaff => '你在此机构工作';

  @override
  String get orgManage => '管理机构和服务';

  @override
  String get orgNoServices => '暂无服务。';

  @override
  String get orgNoWindow => '目前没有登记时段';

  @override
  String orgDrawn(String slots) {
    return '已抽签 · $slots 个名额';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return '登记开放至 $time · $slots 个名额 · 已有 $count 人登记';
  }

  @override
  String get orgClosed => '登记已结束 · 等待抽签';

  @override
  String get orgOpen => '开放';

  @override
  String get orgClosedChip => '已关闭';

  @override
  String get winTitle => '预约';

  @override
  String get winDrawn => '已抽签';

  @override
  String get winOpen => '登记开放中';

  @override
  String get winClosed => '登记已关闭';

  @override
  String winClosesAt(String time) {
    return '登记截止：$time';
  }

  @override
  String winClosedAt(String time) {
    return '登记已于 $time 截止';
  }

  @override
  String get winCommitLabel => '秘密数字的指纹，于登记前公布';

  @override
  String get winCloseAndAssign => '关闭登记并分配名额';

  @override
  String get winCloseAndDraw => '关闭登记并进行抽签';

  @override
  String get winDrawConfirmTitle => '进行抽签？';

  @override
  String get winDrawConfirmBody => '登记将立即关闭，此操作无法撤销。';

  @override
  String get winDrawDone => '抽签完成';

  @override
  String get winCounterCheck => '柜台核验';

  @override
  String winAlreadyRegistered(String idLabel) {
    return '此账户或$idLabel已登记。每人限登记一次。';
  }

  @override
  String get winIdentifier => '身份标识';

  @override
  String get winClosedNotRegistered => '登记已关闭。你未在此时段登记。';

  @override
  String get winRegisterOnce => '登记一次即可';

  @override
  String get winNoRush => '不必着急：第一个登记和最后一个登记完全一样。';

  @override
  String get winFullName => '全名';

  @override
  String get winEnterName => '请输入你的姓名';

  @override
  String get winIdentHelper => '以加密指纹形式存储，而非号码本身。柜台会要求你出示。';

  @override
  String winEnterIdent(String idLabel) {
    return '请输入$idLabel';
  }

  @override
  String get winRegister => '登记';

  @override
  String get winYouCancelled => '你已取消在此时段的登记。';

  @override
  String get winCancelConfirmTitle => '取消登记？';

  @override
  String get winCancelLoseSlot => '你的名额将顺延给下一位，且无法恢复。';

  @override
  String get winCancelNoDraw => '你将不参加抽签。';

  @override
  String get winCancelled => '已取消';

  @override
  String get winCancelMine => '取消我的登记';

  @override
  String get winYouAreRegistered => '你已登记';

  @override
  String winDrawAfter(String time) {
    return '抽签将在 $time 后进行。届时回来查看结果。';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你有 $count 次机会，因为你在之前的时段未中签。',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => '你在候补名单中';

  @override
  String winWaitlistRank(int rank) {
    return '你排第 $rank 位。如果排在你前面的人取消，名额会自动转给你。';
  }

  @override
  String get winYouGotSlot => '你已获得预约';

  @override
  String get winShowCode => '在柜台出示此代码。它不能转让给他人。';

  @override
  String winShowCodeWithId(String idLabel) {
    return '在柜台出示此代码及你的$idLabel。它不能转让给他人。';
  }

  @override
  String get winStatAttempts => '已发送请求';

  @override
  String get winStatRegistered => '已登记';

  @override
  String get winStatRejected => '已拒绝的重复登记';

  @override
  String get winStatSlots => '可用名额';

  @override
  String get winBoardTitle => '公开结果';

  @override
  String get winBoardHint => '长按姓名可取消其预约（例如未到场）。';

  @override
  String get winBoardEmpty => '无人登记。';

  @override
  String get winStatusCancelled => '已取消';

  @override
  String get winStatusWaitlist => '候补名单';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次机会',
    );
    return '$_temp0';
  }

  @override
  String get winYou => '你';

  @override
  String winCancelEntryTitle(String name) {
    return '取消 $name 的预约？';
  }

  @override
  String get winCancelEntryBody => '名额将顺延给下一位。';

  @override
  String get winVerifyBadCommit => '秘密数字与登记前公布的指纹不符。';

  @override
  String get winVerifyOk => '秘密数字与指纹相符，且你手机上算出的顺序与公布的顺序完全一致。';

  @override
  String get winVerifyBadOrder => '秘密数字正确，但公布的顺序与计算结果不符！';

  @override
  String get winVerifyTitle => '不必相信任何人：自己验证';

  @override
  String get winVerifyBody => '这是抽签后公开的秘密数字。你的手机会据此计算顺序，无需询问服务器。';

  @override
  String get winVerifyButton => '在我的手机上重新计算';

  @override
  String get counterTitle => '柜台核验';

  @override
  String get counterCode => '预约代码';

  @override
  String counterShownIdent(String idLabel) {
    return '出示的$idLabel';
  }

  @override
  String get counterCheck => '核验';

  @override
  String get counterValid => '预约有效';

  @override
  String get counterNoMatch => '不匹配：代码错误、已取消或不属于此人。';

  @override
  String get adminNewOrg => '新机构';

  @override
  String get adminNewOrgIntro =>
      '本应用适用于任何安排预约的机构。当名额需求超过你的服务能力时最有帮助：抽签终结抢号、机器人预约和名额倒卖。';

  @override
  String get adminOrgDetails => '机构信息';

  @override
  String get adminOrgName => '机构名称';

  @override
  String get adminOrgNameHint => '萨米医生诊所';

  @override
  String get adminEnterName => '请输入名称';

  @override
  String get adminShareCode => '分享代码';

  @override
  String get adminShareCodeHelper => '客户输入此代码';

  @override
  String get adminSlugInvalid => '小写英文字母、数字和连字符（3–30）';

  @override
  String get adminShortDescOptional => '简短描述（可选）';

  @override
  String get adminCreate => '创建';

  @override
  String get adminShareTitle => '与客户分享你的机构';

  @override
  String get adminShareHint => '客户在“查找机构”中输入此代码。';

  @override
  String get adminServices => '服务';

  @override
  String get adminNoServices => '暂无服务';

  @override
  String get adminEdit => '编辑';

  @override
  String get adminOpenWindowTooltip => '开放登记时段';

  @override
  String get adminAddService => '添加服务';

  @override
  String get adminTeam => '团队';

  @override
  String get adminTeamHelp => '工作人员在柜台核验预约并取消未到场者。管理员管理一切。被添加者须先登录一次应用。';

  @override
  String get adminEmail => '邮箱';

  @override
  String get adminRoleStaff => '工作人员';

  @override
  String get adminRoleAdmin => '管理员';

  @override
  String get adminRoleCustomer => '客户';

  @override
  String get adminAdded => '已添加';

  @override
  String get adminAdd => '添加';

  @override
  String get adminNewService => '新服务';

  @override
  String get adminEditService => '编辑服务';

  @override
  String get adminServiceDetails => '服务信息';

  @override
  String get adminServiceName => '服务名称';

  @override
  String get adminServiceNameHint => '初诊';

  @override
  String get adminBranchOptional => '分店或地点（可选）';

  @override
  String get adminDescOptional => '描述（可选）';

  @override
  String get adminAllocationMode => '名额分配方式';

  @override
  String get adminPreventDuplicates => '防止重复登记';

  @override
  String get adminPreventDuplicatesHelp =>
      '始终：每个账户登记一次。你还可以要求填写一个在柜台核验的号码，防止一人用多个账户登记。';

  @override
  String get adminRequireId => '要求客户提供证件号码';

  @override
  String get adminFieldName => '字段名称';

  @override
  String get adminFieldNameHint => '身份证号、档案号、学号…';

  @override
  String get adminEnterFieldName => '请输入字段名称';

  @override
  String get adminSave => '保存';

  @override
  String get adminSaved => '已保存';

  @override
  String adminWindowTitle(String name) {
    return '时段：$name';
  }

  @override
  String get adminWhenCloses => '登记何时截止？';

  @override
  String get adminFifoCloseHint => '你也可以在时段页面提前分配名额。';

  @override
  String get adminLotteryCloseHint => '然后在时段页面点击“进行抽签”。你也可以提前进行。';

  @override
  String get adminSlotsToHandOut => '要分配的名额';

  @override
  String adminFromDay(String date) {
    return '自 $date';
  }

  @override
  String get adminDaysCount => '天数';

  @override
  String adminFromTime(String time) {
    return '从 $time';
  }

  @override
  String adminToTime(String time) {
    return '到 $time';
  }

  @override
  String get adminSlotLength => '每个名额时长';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
      one: '1 分钟',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '共 $count 个名额',
      one: '共 1 个名额',
      zero: '没有名额',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose => '第一个名额必须在登记截止之后。';

  @override
  String adminMaxSlots(int max) {
    return '每个时段最多 $max 个名额。';
  }

  @override
  String adminMoreSlots(int count) {
    return '还有 $count 个';
  }

  @override
  String get adminRegistrationOpened => '登记已开放';

  @override
  String get adminOpenAndPublish => '开放登记并公布秘密数字的指纹';

  @override
  String get plansNameFree => '免费';

  @override
  String get plansNameFair => '公平';

  @override
  String get plansNameSeniority => '资历';

  @override
  String get plansTitle => '方案与价格';

  @override
  String get plansHero => '由机构支付方案费用。顾客登记始终免费。';

  @override
  String plansCurrentIs(String plan) {
    return '当前方案：$plan';
  }

  @override
  String get plansCurrent => '当前方案';

  @override
  String get plansUpgrade => '升级';

  @override
  String get plansChoose => '选择';

  @override
  String plansUpgraded(String plan) {
    return '你的机构现已使用$plan方案';
  }

  @override
  String get plansFreePrice => '免费';

  @override
  String plansPerMonth(String price) {
    return '$price / 月';
  }

  @override
  String get plansSuitsFree => '适合需求很少超过名额的场所：先到先得。';

  @override
  String get plansSuitsFair => '适合人们抢名额的繁忙场所：公平、可核验的抽签终结抢号和机器人。';

  @override
  String get plansSuitsSeniority => '适合名额稀缺、有人总是落选的情况：等待最久的人获得保证名额。';

  @override
  String get plansFeatFifo => '先到先得';

  @override
  String get plansFeatOneEntry => '每个证件号只能登记一次';

  @override
  String get plansFeatSlotOwner => '名额绑定本人，在柜台核验';

  @override
  String get plansFeatReassign => '取消的名额自动重新分配';

  @override
  String get plansFeatLottery => '抽签：开放那一秒无需抢';

  @override
  String get plansFeatWeighted => '加权抽签（优先群体获得更多机会）';

  @override
  String get plansFeatVerifiable => '任何人都能核验的抽签';

  @override
  String get plansFeatNoSprint => '登记开放时无需抢秒';

  @override
  String get plansFeatBots => '机器人和所有人一样只有一次登记';

  @override
  String get plansFeatSeniority => '按等待资历抽签：连续 N 次未中签后获得保证名额';

  @override
  String get plansFeatNoShow => '未到者封禁 14 天';

  @override
  String get plansCompareTitle => '公平对比';

  @override
  String get plansRowPrice => '顾客免费登记';

  @override
  String get plansRowOneEntry => '每人一次登记';

  @override
  String get plansRowNoRace => '不用抢第一秒';

  @override
  String get plansRowBots => '机器人没有优势';

  @override
  String get plansRowVerifiable => '结果可核验';

  @override
  String get plansRowPriority => '回报等待的人';

  @override
  String get plansRowLosers => '多次未中签后保证名额';

  @override
  String get plansRowNoShow => '对未到者的处罚';

  @override
  String get plansCompareLegend => '✓ 包含 · ◐ 部分（加权抽签提供更多机会，而非保证）· ✗ 不包含';

  @override
  String get plansNote => '顾客登记始终免费。订阅通过 Google Play 按月续订，可随时取消。';

  @override
  String get plansTestMode => '测试模式：不会真实付款';

  @override
  String get adminPlanTitle => '方案';

  @override
  String get adminPlanHelp => '你的方案决定你的服务可以使用哪些分配模式。';

  @override
  String get adminPlansButton => '方案与价格';

  @override
  String adminNeedsPlan(String plan) {
    return '需要$plan';
  }

  @override
  String get adminSeniorTitle => '等待资历';

  @override
  String get adminSeniorAfter => '获得保证名额前的未中签次数';

  @override
  String get adminSeniorAfterHelp => '连续未中签达到此次数的人优先获得名额（2–10）。';

  @override
  String get adminSeniorShare => '保证名额的最大比例 %';

  @override
  String get adminSeniorShareHelp => '其余照常抽签（10–100）。';

  @override
  String get adminSeniorDays => '未中签记录的有效天数';

  @override
  String get adminSeniorDaysHelp => '更早的未中签不再计入（7–365）。';

  @override
  String get adminSeniorNoShow => '错过名额的人将被封禁 14 天；工作人员在柜台标记未到。';

  @override
  String get adminSeniorNeedsId => '资历模式必需，以便未中签记录跟随本人。';

  @override
  String adminNumberRange(int min, int max) {
    return '请输入 $min 到 $max 之间的整数';
  }

  @override
  String get aboutPlansTitle => '方案';

  @override
  String get aboutPlansBody => '机构选择方案；顾客登记始终免费。';

  @override
  String get aboutPlanFree => '先到先得。';

  @override
  String get aboutPlanFair => '每月：抽签、加权抽签、可核验抽签、无需抢号、机器人只有一次登记。';

  @override
  String get aboutPlanSeniority => '每月：包含公平方案的全部功能，另有多次未中签后的保证名额和未到封禁。';

  @override
  String winSeniorityExplain(int after, int share) {
    return '等待资历：连续 $after 次未中签的人本次获得保证名额。最多 $share% 的名额给等待最久的人，其余抽签决定。';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '你已等待 $n 轮。',
      one: '你已等待 1 轮。',
      zero: '你还没有未中签过。',
    );
    return '$_temp0连续 $after 次未中签后，你的名额将得到保证。';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n / $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return '你本轮有资格获得保证名额（最多 $share% 的名额给等待最久的人）。';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '资历 · 已等待 $n 轮',
      one: '资历 · 已等待 1 轮',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      '标记为“资历”的行排在最前（未中签次数多者优先），其余按抽签分数排序。核验也会重新计算这一点。';

  @override
  String get counterMarkNoShow => '标记为未到';

  @override
  String get counterNoShowTitle => '标记为未到？';

  @override
  String get counterNoShowBody => '仅在此人未到场时使用。在资历模式下，此人将被禁止使用此服务 14 天。';

  @override
  String get counterNoShowDone => '已标记为未到';

  @override
  String get counterNoShowFailed => '没有可标记的匹配预约';
}
