// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => '공정한 대기열';

  @override
  String get notConfigured =>
      '이 빌드에는 서버 주소가 없습니다.\nSUPABASE_URL과 SUPABASE_ANON_KEY로 다시 빌드하세요.';

  @override
  String get copy => '복사';

  @override
  String get copied => '복사됨';

  @override
  String get retry => '다시 시도';

  @override
  String get cancel => '취소';

  @override
  String get confirm => '확인';

  @override
  String get language => '언어';

  @override
  String get systemLanguage => '기기 언어';

  @override
  String get modeLottery => '추첨';

  @override
  String get modeWeighted => '가중치 추첨';

  @override
  String get modeFifo => '선착순';

  @override
  String get modeLotteryHelp =>
      '모두가 기간 내에 신청한 뒤, 누구나 검증할 수 있는 추첨을 합니다. 신청 시각은 상관없습니다.';

  @override
  String get modeWeightedHelp =>
      '추첨과 같지만, 이전 기간에 떨어진 사람은 더 높은 확률을 받습니다(최대 5배).';

  @override
  String get modeFifoHelp => '먼저 신청한 사람이 먼저 자리를 받습니다. 모두에게 자리가 충분할 때 적합합니다.';

  @override
  String get errNotAllowed => '이 작업을 할 권한이 없습니다.';

  @override
  String get errWindowClosed => '신청 기간이 마감되었습니다.';

  @override
  String get errWindowOpen => '이 서비스에는 이미 열린 기간이 있습니다. 먼저 추첨을 진행하세요.';

  @override
  String get errUserNotFound => '이 이메일의 사용자가 없습니다. 먼저 앱에 한 번 로그인해야 합니다.';

  @override
  String get errInvalidInput => '잘못된 데이터입니다. 입력란을 확인하세요.';

  @override
  String get errSignIn => '먼저 로그인하세요.';

  @override
  String get errSlugTaken => '이미 사용 중인 기관 코드입니다. 다른 코드를 선택하세요.';

  @override
  String get errSlugFormat => '코드: 영문 소문자, 숫자, 하이픈으로 3~30자.';

  @override
  String get errLogin => '이메일 또는 비밀번호가 틀렸습니다.';

  @override
  String get errOffline => '인터넷에 연결되어 있지 않습니다.';

  @override
  String errGeneric(String details) {
    return '문제가 발생했습니다: $details';
  }

  @override
  String get modeSeniority => '대기 연차 추첨';

  @override
  String get modeSeniorityHelp =>
      '추첨이지만, 여러 번 연속으로 떨어진 사람은 다음번에 자리가 보장됩니다. 아무도 끝없이 기다리지 않습니다.';

  @override
  String get errPlanRequired =>
      '이 배정 방식은 기관 요금제에 포함되어 있지 않습니다. 먼저 요금제를 업그레이드하세요.';

  @override
  String get errNoShowPenalty => '지난 예약에 오지 않아 며칠 동안 이 서비스에 신청할 수 없습니다.';

  @override
  String get errIdRequired =>
      '연차 방식은 각 사람을 한 번만 세기 위해 ID 항목(예: 주민등록번호)이 필요합니다.';

  @override
  String get errPlanLimit => '요금제 한도에 도달했습니다. 더 추가하려면 요금제를 업그레이드하세요.';

  @override
  String get plansNameBusiness => '비즈니스';

  @override
  String get plansSuitsBusiness => '매달 수천 명의 고객을 응대하는 대형 센터용.';

  @override
  String plansMonthly(String n) {
    return '월 최대 $n건 등록';
  }

  @override
  String get plansMonthlyUnlimited => '등록 무제한';

  @override
  String get plansVolumeNote =>
      '가격은 규모에 따라 달라집니다. 고객이 요금제를 넘어서면 다음 요금제로 옮기면 됩니다. 고객을 거절하는 일은 없습니다.';

  @override
  String usageOf(String used, String limit) {
    return '이번 달: $limit건 중 $used건';
  }

  @override
  String usageUnlimited(String used) {
    return '이번 달: $used건';
  }

  @override
  String get usageNear => '이번 달 요금제의 대부분을 사용했습니다. 계속 창구를 열려면 요금제를 업그레이드하세요.';

  @override
  String usageGrace(String date) {
    return '요금제 한도를 넘었습니다. 고객은 계속 등록할 수 있으며 $date까지 새 창구를 열 수 있습니다. 그 후에는 업그레이드하세요.';
  }

  @override
  String get usageBlocked =>
      '요금제 한도를 넘었습니다. 새 창구를 열려면 업그레이드하세요. 열린 창구와 예약은 영향을 받지 않습니다.';

  @override
  String get errStoreUnavailable =>
      '이 기기에서는 Google Play를 사용할 수 없습니다. Google Play를 설치하거나 업데이트한 후 다시 시도하세요.';

  @override
  String get homeNavEntries => '예약';

  @override
  String get homeNavOrgs => '기관';

  @override
  String get homeNavAbout => '정보';

  @override
  String get aboutDeleteAccount => '내 계정 삭제';

  @override
  String get aboutDeleteTitle => '계정을 삭제할까요?';

  @override
  String get aboutDeleteBody =>
      '계정과 신청 내역이 영구 삭제되며, 내가 유일한 관리자인 기관도 함께 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get authTagline => '경쟁도 암표상도 없는 예약, 고객을 받는 모든 기관을 위해.';

  @override
  String get authConfirmSent => '이메일로 확인 링크를 보냈습니다. 이 휴대폰에서 열면 앱에 로그인됩니다.';

  @override
  String get authEmail => '이메일';

  @override
  String get authEmailInvalid => '잘못된 이메일';

  @override
  String get authPassword => '비밀번호';

  @override
  String authPasswordShort(int count) {
    return '$count자 이상';
  }

  @override
  String get authSignUp => '계정 만들기';

  @override
  String get authSignIn => '로그인';

  @override
  String get authHaveAccount => '계정이 있어요: 로그인';

  @override
  String get authNoAccount => '계정이 없어요: 만들기';

  @override
  String get homeTabExplore => '찾기';

  @override
  String get homeTabEntries => '내 예약';

  @override
  String get homeTabOrgs => '내 기관';

  @override
  String get homeTabAbout => '정보';

  @override
  String get homeExploreTitle => '기관 찾기';

  @override
  String get homeExploreHero => '안녕하세요! 기관 코드를 입력하면 서비스를 보고 신청할 수 있습니다.';

  @override
  String get homeEnterCode => '기관 코드 입력';

  @override
  String get homeEnterCodeHelp => '기관에서 clinic-sami 같은 코드나 스캔할 QR 코드를 제공합니다.';

  @override
  String get homeOpen => '열기';

  @override
  String get homeExploreNote =>
      '모든 기관을 위한 범용 앱으로, 수요가 가능한 자리보다 많을 때 가장 유용합니다. 자세한 내용은 \"정보\"에서 확인하세요.';

  @override
  String get homeEntriesHero => '신청한 모든 예약과 그 결과.';

  @override
  String get homeEntriesEmpty => '아직 신청한 예약이 없습니다.';

  @override
  String get homeStatusCancelled => '취소됨';

  @override
  String homeStatusRegistered(String time) {
    return '신청 완료 · 추첨 $time';
  }

  @override
  String homeStatusSlot(String time) {
    return '내 예약: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return '대기자 명단 · $rank번째';
  }

  @override
  String get homeOrgsHero => '내가 관리하거나 근무하는 기관.';

  @override
  String get homeRoleAdmin => '관리자';

  @override
  String get homeRoleStaff => '직원';

  @override
  String get homeOrgsEmpty => '관리하는 기관이 없습니다. 고객 예약을 받는다면 기관을 만드세요.';

  @override
  String get homeCreateOrg => '새 기관 만들기';

  @override
  String get aboutHero => '공정한 예약: 경쟁도, 봇도, 암표상도 없이.';

  @override
  String get aboutWhoTitle => '누구를 위한 앱인가요?';

  @override
  String get aboutWhoBody =>
      '고객 예약을 받는 모든 기관: 병원, 대학, 교육 센터, 매장, 서비스 창구, 정부 기관.';

  @override
  String get aboutWhereTitle => '어디에서 가장 도움이 되나요?';

  @override
  String get aboutWhereBody =>
      '수요가 자리보다 많으면 사람들은 첫 1초에 몰리고, 봇이 자리를 가로채고, 암표상이 되팝니다:';

  @override
  String get aboutWhereList =>
      '• 몇 달씩 예약이 꽉 찬 의사\n• 정원이 제한된 수강 신청\n• 한정판 제품 출시\n• 붐비는 공공 서비스';

  @override
  String get aboutWhenNotTitle => '언제 필요 없나요?';

  @override
  String get aboutWhenNotBody =>
      '자리가 모두에게 충분하다면 일반 예약 앱으로 충분합니다. 여기서 \"선착순\"을 선택하면 일반 예약처럼 작동합니다.';

  @override
  String get aboutHowTitle => '어떻게 작동하나요?';

  @override
  String get aboutHowBody =>
      '1. 기관이 신청 기간을 열고, 신청 시작 전에 비밀 번호의 지문을 공개합니다.\n2. 모두가 기간 중 언제든 한 번 신청합니다. 빠르다고 유리하지 않습니다.\n3. 마감 후 추첨을 하고 비밀 번호를 공개하므로, 누구나 휴대폰에서 계산을 다시 해서 같은 결과를 얻을 수 있습니다.\n4. 예약은 본인 소유이며 양도할 수 없습니다. 취소되면 자동으로 다음 순번에게 넘어갑니다.';

  @override
  String get aboutFairTitle => '왜 선착순이 아닌가요? 추첨은 공정한가요?';

  @override
  String get aboutFairBody =>
      '• 자리가 신청자보다 적으면 선착순은 봇, 더 빠른 인터넷, 그리고 첫 1초에 모든 자리를 가로채 되파는 암표상에게 유리합니다.\n• 추첨에서는 마감 전에 신청한 모두가 정확히 같은 확률을 가집니다. 일찍 신청해도 이득이 없고 늦게 신청해도 손해가 없습니다. 마감 시각은 공개됩니다.\n• 가중치 모드에서는 이전에 떨어진 사람이 최대 5배의 추가 기회를 받습니다.\n• 누구나 직접 추첨을 검증할 수 있습니다.\n• 자리가 모두에게 충분하면 기관은 \"선착순\"을 선택할 수 있습니다.';

  @override
  String get aboutSignOut => '로그아웃';

  @override
  String get orgTitle => '기관';

  @override
  String get orgNotFound => '이 코드의 기관이 없습니다.';

  @override
  String get orgYouAdmin => '이 기관의 관리자입니다';

  @override
  String get orgYouStaff => '이 기관의 직원입니다';

  @override
  String get orgManage => '기관 및 서비스 관리';

  @override
  String get orgNoServices => '아직 서비스가 없습니다.';

  @override
  String get orgNoWindow => '현재 신청 기간이 없습니다';

  @override
  String orgDrawn(String slots) {
    return '추첨 완료 · $slots자리';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return '$time까지 신청 가능 · $slots자리 · $count명 신청';
  }

  @override
  String get orgClosed => '신청 마감 · 추첨 대기 중';

  @override
  String get orgOpen => '진행 중';

  @override
  String get orgClosedChip => '마감';

  @override
  String get winTitle => '예약';

  @override
  String get winDrawn => '추첨 완료';

  @override
  String get winOpen => '신청 진행 중';

  @override
  String get winClosed => '신청 마감';

  @override
  String winClosesAt(String time) {
    return '신청 마감: $time';
  }

  @override
  String winClosedAt(String time) {
    return '신청 마감됨: $time';
  }

  @override
  String get winCommitLabel => '신청 전에 공개된 비밀 번호의 지문';

  @override
  String get winCloseAndAssign => '신청 마감 후 자리 배정';

  @override
  String get winCloseAndDraw => '신청 마감 후 추첨 진행';

  @override
  String get winDrawConfirmTitle => '추첨을 진행할까요?';

  @override
  String get winDrawConfirmBody => '신청이 즉시 마감됩니다. 되돌릴 수 없습니다.';

  @override
  String get winDrawDone => '추첨 완료';

  @override
  String get winCounterCheck => '창구 확인';

  @override
  String winAlreadyRegistered(String idLabel) {
    return '이 계정 또는 $idLabel은(는) 이미 신청되었습니다. 1인 1회만 신청할 수 있습니다.';
  }

  @override
  String get winIdentifier => '식별 번호';

  @override
  String get winClosedNotRegistered => '신청이 마감되었습니다. 이 기간에 신청하지 않았습니다.';

  @override
  String get winRegisterOnce => '한 번만 신청하세요';

  @override
  String get winNoRush => '서두를 필요 없습니다: 처음 신청한 사람과 마지막 신청한 사람이 똑같습니다.';

  @override
  String get winFullName => '이름';

  @override
  String get winEnterName => '이름을 입력하세요';

  @override
  String get winIdentHelper => '번호가 아닌 암호화된 지문으로 저장됩니다. 창구에서 제시를 요청받습니다.';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel 입력';
  }

  @override
  String get winRegister => '신청';

  @override
  String get winYouCancelled => '이 기간의 신청을 취소했습니다.';

  @override
  String get winCancelConfirmTitle => '신청을 취소할까요?';

  @override
  String get winCancelLoseSlot => '내 자리는 다음 순번에게 넘어가며 되찾을 수 없습니다.';

  @override
  String get winCancelNoDraw => '추첨에 참여하지 않게 됩니다.';

  @override
  String get winCancelled => '취소됨';

  @override
  String get winCancelMine => '내 신청 취소';

  @override
  String get winYouAreRegistered => '신청되었습니다';

  @override
  String winDrawAfter(String time) {
    return '$time 이후에 추첨합니다. 그때 다시 와서 결과를 확인하세요.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이전 기간에 당첨되지 않아 $count번의 기회가 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => '대기자 명단에 있습니다';

  @override
  String winWaitlistRank(int rank) {
    return '$rank번째입니다. 앞 사람이 취소하면 그 자리가 자동으로 넘어옵니다.';
  }

  @override
  String get winYouGotSlot => '예약이 확정되었습니다';

  @override
  String get winShowCode => '창구에서 이 코드를 보여주세요. 다른 사람에게 양도할 수 없습니다.';

  @override
  String winShowCodeWithId(String idLabel) {
    return '창구에서 이 코드와 $idLabel을(를) 함께 보여주세요. 다른 사람에게 양도할 수 없습니다.';
  }

  @override
  String get winStatAttempts => '보낸 요청';

  @override
  String get winStatRegistered => '신청자';

  @override
  String get winStatRejected => '거부된 중복';

  @override
  String get winStatSlots => '가능한 자리';

  @override
  String get winBoardTitle => '공개 결과';

  @override
  String get winBoardHint => '이름을 길게 눌러 예약을 취소합니다(예: 노쇼).';

  @override
  String get winBoardEmpty => '신청한 사람이 없습니다.';

  @override
  String get winStatusCancelled => '취소됨';

  @override
  String get winStatusWaitlist => '대기자 명단';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번의 기회',
    );
    return '$_temp0';
  }

  @override
  String get winYou => '나';

  @override
  String winCancelEntryTitle(String name) {
    return '$name님의 예약을 취소할까요?';
  }

  @override
  String get winCancelEntryBody => '다음 순번에게 넘어갑니다.';

  @override
  String get winVerifyBadCommit => '비밀 번호가 신청 전에 공개된 지문과 일치하지 않습니다.';

  @override
  String get winVerifyOk => '비밀 번호가 지문과 일치하며, 휴대폰에서 계산한 순서가 공개된 순서와 정확히 일치합니다.';

  @override
  String get winVerifyBadOrder => '비밀 번호는 맞지만 공개된 순서가 계산 결과와 다릅니다!';

  @override
  String get winVerifyTitle => '아무도 믿지 마세요: 직접 확인하세요';

  @override
  String get winVerifyBody =>
      '추첨 후 공개된 비밀 번호입니다. 휴대폰이 서버에 묻지 않고 이 번호로 순서를 계산합니다.';

  @override
  String get winVerifyButton => '내 휴대폰에서 다시 계산';

  @override
  String get counterTitle => '창구 확인';

  @override
  String get counterCode => '예약 코드';

  @override
  String counterShownIdent(String idLabel) {
    return '제시한 $idLabel';
  }

  @override
  String get counterCheck => '확인';

  @override
  String get counterValid => '유효한 예약';

  @override
  String get counterNoMatch => '일치하지 않음: 코드가 틀렸거나, 취소되었거나, 이 사람의 것이 아닙니다.';

  @override
  String get adminNewOrg => '새 기관';

  @override
  String get adminNewOrgIntro =>
      '예약을 받는 모든 기관에서 사용할 수 있습니다. 자리 수요가 처리 능력을 넘을 때 가장 도움이 됩니다: 추첨으로 예약 경쟁, 봇 예약, 자리 되팔기를 없앱니다.';

  @override
  String get adminOrgDetails => '기관 정보';

  @override
  String get adminOrgName => '기관 이름';

  @override
  String get adminOrgNameHint => '사미 의원';

  @override
  String get adminEnterName => '이름을 입력하세요';

  @override
  String get adminShareCode => '공유 코드';

  @override
  String get adminShareCodeHelper => '고객이 이 코드를 입력합니다';

  @override
  String get adminSlugInvalid => '영문 소문자, 숫자, 하이픈(3–30)';

  @override
  String get adminShortDescOptional => '짧은 설명(선택)';

  @override
  String get adminCreate => '만들기';

  @override
  String get adminShareTitle => '고객에게 기관 공유';

  @override
  String get adminShareHint => '고객은 \"기관 찾기\"에 이 코드를 입력합니다.';

  @override
  String get adminServices => '서비스';

  @override
  String get adminNoServices => '아직 서비스가 없습니다';

  @override
  String get adminEdit => '편집';

  @override
  String get adminOpenWindowTooltip => '신청 기간 열기';

  @override
  String get adminAddService => '서비스 추가';

  @override
  String get adminTeam => '팀';

  @override
  String get adminTeamHelp =>
      '직원은 창구에서 예약을 확인하고 노쇼를 취소합니다. 관리자는 모든 것을 관리합니다. 추가하기 전에 해당 사용자가 앱에 한 번 로그인해야 합니다.';

  @override
  String get adminEmail => '이메일';

  @override
  String get adminRoleStaff => '직원';

  @override
  String get adminRoleAdmin => '관리자';

  @override
  String get adminRoleCustomer => '고객';

  @override
  String get adminAdded => '추가됨';

  @override
  String get adminAdd => '추가';

  @override
  String get adminNewService => '새 서비스';

  @override
  String get adminEditService => '서비스 편집';

  @override
  String get adminServiceDetails => '서비스 정보';

  @override
  String get adminServiceName => '서비스 이름';

  @override
  String get adminServiceNameHint => '초진';

  @override
  String get adminBranchOptional => '지점 또는 위치(선택)';

  @override
  String get adminDescOptional => '설명(선택)';

  @override
  String get adminAllocationMode => '자리 배정 방식';

  @override
  String get adminPreventDuplicates => '중복 신청 방지';

  @override
  String get adminPreventDuplicatesHelp =>
      '항상: 계정당 1회 신청. 창구에서 확인하는 번호를 필수로 하면 한 사람이 여러 계정으로 신청하는 것을 막을 수 있습니다.';

  @override
  String get adminRequireId => '고객에게 신분 번호 요청';

  @override
  String get adminFieldName => '항목 이름';

  @override
  String get adminFieldNameHint => '신분증 번호, 차트 번호, 학번…';

  @override
  String get adminEnterFieldName => '항목 이름을 입력하세요';

  @override
  String get adminSave => '저장';

  @override
  String get adminSaved => '저장됨';

  @override
  String adminWindowTitle(String name) {
    return '기간: $name';
  }

  @override
  String get adminWhenCloses => '신청은 언제 마감되나요?';

  @override
  String get adminFifoCloseHint => '기간 페이지에서 미리 자리를 배정할 수도 있습니다.';

  @override
  String get adminLotteryCloseHint =>
      '그다음 기간 페이지에서 \"추첨 진행\"을 누르세요. 미리 진행할 수도 있습니다.';

  @override
  String get adminSlotsToHandOut => '배정할 자리';

  @override
  String adminFromDay(String date) {
    return '$date부터';
  }

  @override
  String get adminDaysCount => '일수';

  @override
  String adminFromTime(String time) {
    return '$time부터';
  }

  @override
  String adminToTime(String time) {
    return '$time까지';
  }

  @override
  String get adminSlotLength => '자리당 시간';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '총 $count자리',
      one: '총 1자리',
      zero: '자리 없음',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose => '첫 자리는 신청 마감 이후여야 합니다.';

  @override
  String adminMaxSlots(int max) {
    return '기간당 최대 $max자리입니다.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count개 더';
  }

  @override
  String get adminRegistrationOpened => '신청이 시작되었습니다';

  @override
  String get adminOpenAndPublish => '신청을 열고 비밀 번호의 지문 공개';

  @override
  String get plansNameFree => '무료';

  @override
  String get plansNameFair => '공정';

  @override
  String get plansNameSeniority => '연차';

  @override
  String get plansTitle => '요금제 및 가격';

  @override
  String get plansHero => '요금제 비용은 기관이 냅니다. 고객 신청은 항상 무료입니다.';

  @override
  String plansCurrentIs(String plan) {
    return '현재 요금제: $plan';
  }

  @override
  String get plansCurrent => '현재 요금제';

  @override
  String get plansUpgrade => '업그레이드';

  @override
  String get plansChoose => '선택';

  @override
  String plansUpgraded(String plan) {
    return '기관이 이제 $plan 요금제를 사용합니다';
  }

  @override
  String get plansFreePrice => '무료';

  @override
  String plansPerMonth(String price) {
    return '$price / 월';
  }

  @override
  String get plansSuitsFree => '수요가 자리를 넘는 일이 드문 곳에 적합: 선착순.';

  @override
  String get plansSuitsFair =>
      '사람들이 자리를 두고 경쟁하는 붐비는 곳에 적합: 공정하고 검증 가능한 추첨으로 경쟁과 봇을 끝냅니다.';

  @override
  String get plansSuitsSeniority =>
      '일부 사람이 계속 떨어지는 부족한 자리에 적합: 가장 오래 기다린 사람에게 차례가 보장됩니다.';

  @override
  String get plansFeatFifo => '선착순';

  @override
  String get plansFeatOneEntry => 'ID당 신청 1회';

  @override
  String get plansFeatSlotOwner => '자리는 본인에게 귀속, 창구에서 확인';

  @override
  String get plansFeatReassign => '취소된 자리는 자동 재배정';

  @override
  String get plansFeatLottery => '추첨: 오픈 순간 경쟁 없음';

  @override
  String get plansFeatWeighted => '가중치 추첨(우선 그룹은 더 많은 기회)';

  @override
  String get plansFeatVerifiable => '누구나 확인할 수 있는 검증 가능한 추첨';

  @override
  String get plansFeatNoSprint => '신청 오픈 순간 서두를 필요 없음';

  @override
  String get plansFeatBots => '봇도 모두와 똑같이 신청 1회';

  @override
  String get plansFeatSeniority => '대기 연차 추첨: N회 연속 탈락 후 자리 보장';

  @override
  String get plansFeatNoShow => '노쇼는 14일간 차단';

  @override
  String get plansCompareTitle => '공정 비교';

  @override
  String get plansRowPrice => '고객 무료 신청';

  @override
  String get plansRowOneEntry => '1인 1회 신청';

  @override
  String get plansRowNoRace => '첫 1초 경쟁 없음';

  @override
  String get plansRowBots => '봇에게 유리함 없음';

  @override
  String get plansRowVerifiable => '결과 검증 가능';

  @override
  String get plansRowPriority => '기다린 사람을 보상';

  @override
  String get plansRowLosers => '반복 탈락 후 자리 보장';

  @override
  String get plansRowNoShow => '노쇼 페널티';

  @override
  String get plansCompareLegend =>
      '✓ 포함 · ◐ 일부(가중치 추첨은 기회를 늘릴 뿐 보장은 아님) · ✗ 미포함';

  @override
  String get plansNote =>
      '고객 신청은 항상 무료입니다. 구독은 Google Play를 통해 매월 갱신되며 언제든지 해지할 수 있습니다.';

  @override
  String get plansTestMode => '테스트 모드: 실제 결제 없음';

  @override
  String get adminPlanTitle => '요금제';

  @override
  String get adminPlanHelp => '요금제에 따라 서비스에서 사용할 수 있는 배정 방식이 정해집니다.';

  @override
  String get adminPlansButton => '요금제 및 가격';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan 필요';
  }

  @override
  String get adminSeniorTitle => '대기 연차';

  @override
  String get adminSeniorAfter => '자리 보장 전 탈락 횟수';

  @override
  String get adminSeniorAfterHelp => '이 횟수만큼 연속으로 떨어진 사람이 먼저 자리를 받습니다(2–10).';

  @override
  String get adminSeniorShare => '보장 자리 최대 %';

  @override
  String get adminSeniorShareHelp => '나머지는 평소처럼 추첨합니다(10–100).';

  @override
  String get adminSeniorDays => '탈락 기록 만료 일수';

  @override
  String get adminSeniorDaysHelp => '이보다 오래된 탈락은 세지 않습니다(7–365).';

  @override
  String get adminSeniorNoShow =>
      '자리에 오지 않은 사람은 14일간 차단되며, 직원이 창구에서 노쇼를 표시합니다.';

  @override
  String get adminSeniorNeedsId => '연차 방식에 필수이며, 탈락 기록이 본인을 따라갑니다.';

  @override
  String adminNumberRange(int min, int max) {
    return '$min에서 $max 사이의 정수를 입력하세요';
  }

  @override
  String get aboutPlansTitle => '요금제';

  @override
  String get aboutPlansBody => '기관이 요금제를 선택하며, 고객 신청은 항상 무료입니다.';

  @override
  String get aboutPlanFree => '선착순.';

  @override
  String get aboutPlanFair => '/ 월: 추첨, 가중치 추첨, 검증 가능한 추첨, 경쟁 없음, 봇도 신청 1회.';

  @override
  String get aboutPlanSeniority =>
      '/ 월: 공정 요금제의 모든 기능 + 반복 탈락 후 자리 보장 및 노쇼 차단.';

  @override
  String winSeniorityExplain(int after, int share) {
    return '대기 연차: $after회 연속으로 떨어진 사람은 이번에 자리가 보장됩니다. 자리의 최대 $share%는 가장 오래 기다린 사람에게, 나머지는 추첨으로 배정됩니다.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n회 기다렸습니다.',
      one: '1회 기다렸습니다.',
      zero: '아직 추첨에서 떨어진 적이 없습니다.',
    );
    return '$_temp0 $after회 연속 탈락하면 자리가 보장됩니다.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n / $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return '이번 회차에 자리 보장 대상입니다(자리의 최대 $share%는 가장 오래 기다린 사람에게 배정).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '연차 · $n회 대기',
      one: '연차 · 1회 대기',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      '\'연차\'로 표시된 행이 먼저 정렬되고(탈락 횟수가 많은 순), 나머지는 추첨 점수 순입니다. 검증 시에도 이를 다시 계산합니다.';

  @override
  String get counterMarkNoShow => '노쇼로 표시';

  @override
  String get counterNoShowTitle => '노쇼로 표시할까요?';

  @override
  String get counterNoShowBody =>
      '본인이 오지 않은 경우에만 사용하세요. 연차 방식에서는 이 서비스를 14일간 이용할 수 없게 됩니다.';

  @override
  String get counterNoShowDone => '노쇼로 표시했습니다';

  @override
  String get counterNoShowFailed => '표시할 일치하는 예약이 없습니다';
}
