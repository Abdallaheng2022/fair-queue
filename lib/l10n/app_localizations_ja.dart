// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'フェアキュー';

  @override
  String get notConfigured =>
      'このビルドにはサーバーアドレスがありません。\nSUPABASE_URL と SUPABASE_ANON_KEY を指定して再ビルドしてください。';

  @override
  String get copy => 'コピー';

  @override
  String get copied => 'コピーしました';

  @override
  String get retry => '再試行';

  @override
  String get cancel => 'キャンセル';

  @override
  String get confirm => '確認';

  @override
  String get language => '言語';

  @override
  String get systemLanguage => '端末の言語';

  @override
  String get modeLottery => '抽選';

  @override
  String get modeWeighted => '重み付き抽選';

  @override
  String get modeFifo => '先着順';

  @override
  String get modeLotteryHelp =>
      '期間中に全員が登録し、その後だれでも検証できる抽選を行います。登録した時刻は関係ありません。';

  @override
  String get modeWeightedHelp => '抽選と同じですが、以前の受付で落選した人ほど当選確率が上がります（最大 5 倍）。';

  @override
  String get modeFifoHelp => '先に登録した人から枠を獲得します。全員分の枠がある場合に適しています。';

  @override
  String get errNotAllowed => 'この操作を行う権限がありません。';

  @override
  String get errWindowClosed => '受付期間は終了しました。';

  @override
  String get errWindowOpen => 'このサービスには受付中の期間がすでにあります。先に抽選を行ってください。';

  @override
  String get errUserNotFound => 'このメールアドレスのユーザーはいません。先に一度アプリにログインしてもらう必要があります。';

  @override
  String get errInvalidInput => 'データが無効です。入力内容を確認してください。';

  @override
  String get errSignIn => '先にログインしてください。';

  @override
  String get errSlugTaken => 'この組織コードは使用されています。別のコードを選んでください。';

  @override
  String get errSlugFormat => 'コード：英小文字・数字・ハイフンで 3〜30 文字。';

  @override
  String get errLogin => 'メールアドレスまたはパスワードが違います。';

  @override
  String get errOffline => 'インターネットに接続されていません。';

  @override
  String errGeneric(String details) {
    return 'エラーが発生しました：$details';
  }

  @override
  String get modeSeniority => '待ち順位付き抽選';

  @override
  String get modeSeniorityHelp =>
      '抽選ですが、連続して何度も落選した人は次回の枠が保証されます。いつまでも待つ人はいません。';

  @override
  String get errPlanRequired => 'この割り当て方式は組織のプランに含まれていません。先にプランをアップグレードしてください。';

  @override
  String get errNoShowPenalty => '前回の予約に来なかったため、数日間このサービスに登録できません。';

  @override
  String get errIdRequired => '待ち順位方式では、各人を一度だけ数えるために ID 項目（例：身分証番号）が必要です。';

  @override
  String get errPlanLimit => 'プランの上限に達しました。さらに追加するにはプランをアップグレードしてください。';

  @override
  String get plansNameBusiness => 'ビジネス';

  @override
  String get plansSuitsBusiness => '毎月数千人の顧客に対応する大規模センター向け。';

  @override
  String plansMonthly(String n) {
    return '月 $n 件まで登録可能';
  }

  @override
  String get plansMonthlyUnlimited => '登録数無制限';

  @override
  String get plansVolumeNote =>
      '料金は規模に応じて変わります。顧客数がプランを超えたら次のプランへ。顧客を断ることはありません。';

  @override
  String usageOf(String used, String limit) {
    return '今月：$limit 件中 $used 件';
  }

  @override
  String usageUnlimited(String used) {
    return '今月：$used 件';
  }

  @override
  String get usageNear => '今月はプランの大半を使いました。窓口を開き続けるにはプランをアップグレードしてください。';

  @override
  String usageGrace(String date) {
    return 'プランの上限を超えました。顧客は引き続き登録でき、$date までは新しい窓口を開けます。その後はアップグレードが必要です。';
  }

  @override
  String get usageBlocked =>
      'プランの上限を超えました。新しい窓口を開くにはアップグレードしてください。開いている窓口と予約には影響しません。';

  @override
  String get errStoreUnavailable =>
      'この端末では Google Play を利用できません。Google Play をインストールまたは更新してから、もう一度お試しください。';

  @override
  String get homeNavEntries => '予約';

  @override
  String get homeNavOrgs => '組織';

  @override
  String get homeNavAbout => '概要';

  @override
  String get aboutDeleteAccount => 'アカウントを削除';

  @override
  String get aboutDeleteTitle => 'アカウントを削除しますか？';

  @override
  String get aboutDeleteBody =>
      'アカウントと登録は完全に削除され、あなたが唯一の管理者である組織も削除されます。元に戻すことはできません。';

  @override
  String get authTagline => '争奪戦も転売屋もない予約を、顧客を予約で受け付けるあらゆる組織に。';

  @override
  String get authConfirmSent => '確認リンクをメールで送信しました。このスマホで開くと、アプリにログインします。';

  @override
  String get authEmail => 'メールアドレス';

  @override
  String get authEmailInvalid => '無効なメールアドレス';

  @override
  String get authPassword => 'パスワード';

  @override
  String authPasswordShort(int count) {
    return '$count 文字以上';
  }

  @override
  String get authSignUp => 'アカウント作成';

  @override
  String get authSignIn => 'ログイン';

  @override
  String get authHaveAccount => 'アカウントをお持ちの方：ログイン';

  @override
  String get authNoAccount => 'アカウントがない方：新規作成';

  @override
  String get homeTabExplore => '探す';

  @override
  String get homeTabEntries => '予約';

  @override
  String get homeTabOrgs => '組織';

  @override
  String get homeTabAbout => '概要';

  @override
  String get homeExploreTitle => '組織を探す';

  @override
  String get homeExploreHero => 'こんにちは！組織のコードを入力すると、サービスの確認と登録ができます。';

  @override
  String get homeEnterCode => '組織コードを入力';

  @override
  String get homeEnterCodeHelp =>
      '組織から clinic-sami のようなコード、または読み取り用の QR コードが提供されます。';

  @override
  String get homeOpen => '開く';

  @override
  String get homeExploreNote =>
      'あらゆる組織向けの汎用アプリで、需要が枠数を上回るときに特に役立ちます。詳しくは「概要」へ。';

  @override
  String get homeEntriesHero => '登録したすべての予約とその結果。';

  @override
  String get homeEntriesEmpty => 'まだ予約を登録していません。';

  @override
  String get homeStatusCancelled => 'キャンセル済み';

  @override
  String homeStatusRegistered(String time) {
    return '登録済み · 抽選 $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'あなたの予約：$time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'キャンセル待ち · $rank 番目';
  }

  @override
  String get homeOrgsHero => 'あなたが管理または勤務している組織。';

  @override
  String get homeRoleAdmin => '管理者';

  @override
  String get homeRoleStaff => 'スタッフ';

  @override
  String get homeOrgsEmpty => '管理している組織はありません。顧客の予約を受け付ける場合は、組織を作成してください。';

  @override
  String get homeCreateOrg => '新しい組織を作成';

  @override
  String get aboutHero => '公平な予約：争奪戦なし、ボットなし、転売屋なし。';

  @override
  String get aboutWhoTitle => 'このアプリはだれのため？';

  @override
  String get aboutWhoBody =>
      '顧客の予約を受け付けるあらゆる組織：クリニック、大学、研修センター、店舗、サービス窓口、官公庁など。';

  @override
  String get aboutWhereTitle => '特に役立つ場面は？';

  @override
  String get aboutWhereBody => '需要が枠数を上回ると、人々は最初の 1 秒を争い、ボットが枠を奪い、転売屋が転売します：';

  @override
  String get aboutWhereList =>
      '• 数か月先まで埋まっている医師\n• 定員のある履修登録\n• 数量限定の商品発売\n• 混雑する公共サービス';

  @override
  String get aboutWhenNotTitle => '必要ないのはどんなとき？';

  @override
  String get aboutWhenNotBody =>
      '全員分の枠があるなら、普通の予約アプリで十分です。ここで「先着順」を選べば、通常の予約と同じように使えます。';

  @override
  String get aboutHowTitle => 'しくみ';

  @override
  String get aboutHowBody =>
      '1. 組織が受付期間を開き、受付開始前に秘密の数値の指紋を公開します。\n2. 全員が期間中いつでも 1 回だけ登録します。速さは関係ありません。\n3. 締め切り後に抽選を行い秘密の数値を公開するので、だれでも自分のスマホで計算をやり直し、同じ結果を得られます。\n4. 予約は本人のもので、譲渡できません。キャンセルされると自動的に次の人に回ります。';

  @override
  String get aboutFairTitle => 'なぜ先着順ではないの？抽選は公平？';

  @override
  String get aboutFairBody =>
      '• 枠が応募者より少ないとき、先着順はボット、速い回線、そして最初の 1 秒で枠を独占して転売する転売屋に有利になります。\n• 抽選では、締め切り前に登録した全員がまったく同じ確率を持ちます。早く登録しても得はなく、遅く登録しても損はありません。締め切りは公開されています。\n• 重み付きモードでは、以前落選した人に最大 5 倍の追加チャンスがあります。\n• だれでも自分で抽選を検証できます。\n• 全員分の枠があれば、組織は「先着順」を選べます。';

  @override
  String get aboutSignOut => 'ログアウト';

  @override
  String get orgTitle => '組織';

  @override
  String get orgNotFound => 'このコードの組織はありません。';

  @override
  String get orgYouAdmin => 'あなたはこの組織の管理者です';

  @override
  String get orgYouStaff => 'あなたはこの組織のスタッフです';

  @override
  String get orgManage => '組織とサービスを管理';

  @override
  String get orgNoServices => 'サービスはまだありません。';

  @override
  String get orgNoWindow => '現在受付期間はありません';

  @override
  String orgDrawn(String slots) {
    return '抽選済み · $slots 枠';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return '$time まで受付中 · $slots 枠 · $count 人登録';
  }

  @override
  String get orgClosed => '受付終了 · 抽選待ち';

  @override
  String get orgOpen => '受付中';

  @override
  String get orgClosedChip => '終了';

  @override
  String get winTitle => '予約';

  @override
  String get winDrawn => '抽選済み';

  @override
  String get winOpen => '受付中';

  @override
  String get winClosed => '受付終了';

  @override
  String winClosesAt(String time) {
    return '受付締め切り：$time';
  }

  @override
  String winClosedAt(String time) {
    return '受付終了：$time';
  }

  @override
  String get winCommitLabel => '受付前に公開された秘密の数値の指紋';

  @override
  String get winCloseAndAssign => '受付を締め切って枠を割り当てる';

  @override
  String get winCloseAndDraw => '受付を締め切って抽選する';

  @override
  String get winDrawConfirmTitle => '抽選を行いますか？';

  @override
  String get winDrawConfirmBody => '受付はすぐに締め切られます。元に戻せません。';

  @override
  String get winDrawDone => '抽選が完了しました';

  @override
  String get winCounterCheck => '窓口で確認';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'このアカウントまたは$idLabelはすでに登録されています。登録は 1 人 1 回です。';
  }

  @override
  String get winIdentifier => '識別番号';

  @override
  String get winClosedNotRegistered => '受付は終了しました。この期間には登録していません。';

  @override
  String get winRegisterOnce => '登録は 1 回だけ';

  @override
  String get winNoRush => '急ぐ必要はありません：最初に登録しても最後に登録しても同じです。';

  @override
  String get winFullName => '氏名';

  @override
  String get winEnterName => '名前を入力してください';

  @override
  String get winIdentHelper => '番号そのものではなく暗号化された指紋として保存されます。窓口で提示を求められます。';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabelを入力';
  }

  @override
  String get winRegister => '登録';

  @override
  String get winYouCancelled => 'この期間の登録をキャンセルしました。';

  @override
  String get winCancelConfirmTitle => '登録をキャンセルしますか？';

  @override
  String get winCancelLoseSlot => 'あなたの枠は次の人に回り、元に戻せません。';

  @override
  String get winCancelNoDraw => '抽選に参加しなくなります。';

  @override
  String get winCancelled => 'キャンセルしました';

  @override
  String get winCancelMine => '登録をキャンセル';

  @override
  String get winYouAreRegistered => '登録済みです';

  @override
  String winDrawAfter(String time) {
    return '抽選は $time 以降に行われます。その後に結果を確認してください。';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '以前の期間で落選したため、$count 回分のチャンスがあります。',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'キャンセル待ちです';

  @override
  String winWaitlistRank(int rank) {
    return 'あなたは $rank 番目です。前の人がキャンセルすると、その枠が自動的にあなたに回ります。';
  }

  @override
  String get winYouGotSlot => '予約が確定しました';

  @override
  String get winShowCode => 'このコードを窓口で提示してください。他の人に譲渡できません。';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'このコードを$idLabelとともに窓口で提示してください。他の人に譲渡できません。';
  }

  @override
  String get winStatAttempts => '送信されたリクエスト';

  @override
  String get winStatRegistered => '登録数';

  @override
  String get winStatRejected => '拒否された重複';

  @override
  String get winStatSlots => '利用可能な枠';

  @override
  String get winBoardTitle => '公開結果';

  @override
  String get winBoardHint => '名前を長押しすると予約をキャンセルできます（例：来なかった場合）。';

  @override
  String get winBoardEmpty => '登録者はいません。';

  @override
  String get winStatusCancelled => 'キャンセル済み';

  @override
  String get winStatusWaitlist => 'キャンセル待ち';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回のチャンス',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'あなた';

  @override
  String winCancelEntryTitle(String name) {
    return '$name さんの予約をキャンセルしますか？';
  }

  @override
  String get winCancelEntryBody => '次の人に回ります。';

  @override
  String get winVerifyBadCommit => '秘密の数値が受付前に公開された指紋と一致しません。';

  @override
  String get winVerifyOk => '秘密の数値は指紋と一致し、スマホで計算した順番も公開された順番と完全に一致しました。';

  @override
  String get winVerifyBadOrder => '秘密の数値は正しいですが、公開された順番が計算結果と一致しません！';

  @override
  String get winVerifyTitle => 'だれも信用しなくていい：自分で検証';

  @override
  String get winVerifyBody =>
      'これは抽選後に公開された秘密の数値です。スマホはサーバーに問い合わせずに、ここから順番を計算します。';

  @override
  String get winVerifyButton => 'スマホで再計算';

  @override
  String get counterTitle => '窓口で確認';

  @override
  String get counterCode => '予約コード';

  @override
  String counterShownIdent(String idLabel) {
    return '提示された$idLabel';
  }

  @override
  String get counterCheck => '確認';

  @override
  String get counterValid => '有効な予約です';

  @override
  String get counterNoMatch => '一致しません：コードが違う、キャンセル済み、またはこの人のものではありません。';

  @override
  String get adminNewOrg => '新しい組織';

  @override
  String get adminNewOrgIntro =>
      '予約を受け付けるあらゆる組織で使えます。枠の需要が対応能力を上回るときに特に役立ちます：抽選で争奪戦、ボット予約、枠の転売をなくします。';

  @override
  String get adminOrgDetails => '組織の詳細';

  @override
  String get adminOrgName => '組織名';

  @override
  String get adminOrgNameHint => 'サミ・クリニック';

  @override
  String get adminEnterName => '名前を入力してください';

  @override
  String get adminShareCode => '共有コード';

  @override
  String get adminShareCodeHelper => '顧客はこのコードを入力します';

  @override
  String get adminSlugInvalid => '英小文字・数字・ハイフン（3〜30）';

  @override
  String get adminShortDescOptional => '短い説明（任意）';

  @override
  String get adminCreate => '作成';

  @override
  String get adminShareTitle => '組織を顧客と共有';

  @override
  String get adminShareHint => '顧客は「組織を探す」でこのコードを入力します。';

  @override
  String get adminServices => 'サービス';

  @override
  String get adminNoServices => 'サービスはまだありません';

  @override
  String get adminEdit => '編集';

  @override
  String get adminOpenWindowTooltip => '受付期間を開く';

  @override
  String get adminAddService => 'サービスを追加';

  @override
  String get adminTeam => 'チーム';

  @override
  String get adminTeamHelp =>
      'スタッフは窓口で予約を確認し、来なかった人をキャンセルします。管理者はすべてを管理します。追加する前に、その人が一度アプリにログインしている必要があります。';

  @override
  String get adminEmail => 'メールアドレス';

  @override
  String get adminRoleStaff => 'スタッフ';

  @override
  String get adminRoleAdmin => '管理者';

  @override
  String get adminRoleCustomer => '顧客';

  @override
  String get adminAdded => '追加しました';

  @override
  String get adminAdd => '追加';

  @override
  String get adminNewService => '新しいサービス';

  @override
  String get adminEditService => 'サービスを編集';

  @override
  String get adminServiceDetails => 'サービスの詳細';

  @override
  String get adminServiceName => 'サービス名';

  @override
  String get adminServiceNameHint => '初診';

  @override
  String get adminBranchOptional => '支店または場所（任意）';

  @override
  String get adminDescOptional => '説明（任意）';

  @override
  String get adminAllocationMode => '枠の割り当て方法';

  @override
  String get adminPreventDuplicates => '重複登録を防ぐ';

  @override
  String get adminPreventDuplicatesHelp =>
      '常に：1 アカウントにつき 1 回の登録。さらに窓口で確認する番号を必須にすれば、1 人が複数アカウントで登録することを防げます。';

  @override
  String get adminRequireId => '顧客に ID 番号を求める';

  @override
  String get adminFieldName => '項目名';

  @override
  String get adminFieldNameHint => '身分証番号、カルテ番号、学籍番号…';

  @override
  String get adminEnterFieldName => '項目名を入力してください';

  @override
  String get adminSave => '保存';

  @override
  String get adminSaved => '保存しました';

  @override
  String adminWindowTitle(String name) {
    return '受付期間：$name';
  }

  @override
  String get adminWhenCloses => '受付はいつ締め切りますか？';

  @override
  String get adminFifoCloseHint => '受付期間のページから早めに枠を割り当てることもできます。';

  @override
  String get adminLotteryCloseHint =>
      'その後、受付期間のページで「抽選する」を押してください。早めに実行することもできます。';

  @override
  String get adminSlotsToHandOut => '割り当てる枠';

  @override
  String adminFromDay(String date) {
    return '$date から';
  }

  @override
  String get adminDaysCount => '日数';

  @override
  String adminFromTime(String time) {
    return '$time から';
  }

  @override
  String adminToTime(String time) {
    return '$time まで';
  }

  @override
  String get adminSlotLength => '1 枠の長さ';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分',
      one: '1 分',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '合計：$count 枠',
      one: '合計：1 枠',
      zero: '枠なし',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose => '最初の枠は受付締め切り後にしてください。';

  @override
  String adminMaxSlots(int max) {
    return '1 期間あたり最大 $max 枠です。';
  }

  @override
  String adminMoreSlots(int count) {
    return 'ほか $count 件';
  }

  @override
  String get adminRegistrationOpened => '受付を開始しました';

  @override
  String get adminOpenAndPublish => '受付を開始して秘密の数値の指紋を公開';

  @override
  String get plansNameFree => '無料';

  @override
  String get plansNameFair => 'フェア';

  @override
  String get plansNameSeniority => '待ち順位';

  @override
  String get plansTitle => 'プランと料金';

  @override
  String get plansHero => 'プランの料金は組織が支払います。利用者の登録は常に無料です。';

  @override
  String plansCurrentIs(String plan) {
    return '現在のプラン：$plan';
  }

  @override
  String get plansCurrent => '現在のプラン';

  @override
  String get plansUpgrade => 'アップグレード';

  @override
  String get plansChoose => '選択';

  @override
  String plansUpgraded(String plan) {
    return '組織は $plan プランになりました';
  }

  @override
  String get plansFreePrice => '無料';

  @override
  String plansPerMonth(String price) {
    return '$price / 月';
  }

  @override
  String get plansSuitsFree => '需要が枠を超えることが少ない場所向け：先着順。';

  @override
  String get plansSuitsFair => '人々が枠を奪い合う混雑した場所向け：公平で検証できる抽選が争奪戦とボットを終わらせます。';

  @override
  String get plansSuitsSeniority => '一部の人が落選し続ける少ない枠向け：最も長く待った人に枠が保証されます。';

  @override
  String get plansFeatFifo => '先着順';

  @override
  String get plansFeatOneEntry => 'ID ごとに登録は 1 回';

  @override
  String get plansFeatSlotOwner => '枠は本人に紐づき、窓口で確認';

  @override
  String get plansFeatReassign => 'キャンセルされた枠は自動で再割り当て';

  @override
  String get plansFeatLottery => '抽選：受付開始の瞬間に争う必要なし';

  @override
  String get plansFeatWeighted => '重み付き抽選（優先グループは当選確率が上がる）';

  @override
  String get plansFeatVerifiable => 'だれでも確認できる検証可能な抽選';

  @override
  String get plansFeatNoSprint => '受付開始の瞬間に急ぐ必要なし';

  @override
  String get plansFeatBots => 'ボットも全員と同じく登録は 1 回だけ';

  @override
  String get plansFeatSeniority => '待ち順位付き抽選：N 回連続で落選すると枠を保証';

  @override
  String get plansFeatNoShow => '無断欠席は 14 日間ブロック';

  @override
  String get plansCompareTitle => '公平な比較';

  @override
  String get plansRowPrice => '利用者の登録は無料';

  @override
  String get plansRowOneEntry => '1 人 1 回の登録';

  @override
  String get plansRowNoRace => '最初の 1 秒の争奪なし';

  @override
  String get plansRowBots => 'ボットに有利なし';

  @override
  String get plansRowVerifiable => '結果を検証できる';

  @override
  String get plansRowPriority => '待った人が報われる';

  @override
  String get plansRowLosers => '何度も落選した人に枠を保証';

  @override
  String get plansRowNoShow => '無断欠席へのペナルティ';

  @override
  String get plansCompareLegend => '✓ 含む · ◐ 一部（重み付き抽選は確率を上げるが保証ではない）· ✗ 含まない';

  @override
  String get plansNote =>
      '利用者の登録は常に無料です。サブスクリプションは Google Play で毎月更新され、いつでも解約できます。';

  @override
  String get plansTestMode => 'テストモード：実際の支払いはありません';

  @override
  String get adminPlanTitle => 'プラン';

  @override
  String get adminPlanHelp => 'プランによって、サービスで使える割り当て方式が決まります。';

  @override
  String get adminPlansButton => 'プランと料金';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan が必要';
  }

  @override
  String get adminSeniorTitle => '待ち順位';

  @override
  String get adminSeniorAfter => '枠が保証されるまでの落選回数';

  @override
  String get adminSeniorAfterHelp => 'この回数連続で落選した人が優先して枠を得ます（2〜10）。';

  @override
  String get adminSeniorShare => '保証する枠の最大 %';

  @override
  String get adminSeniorShareHelp => '残りは通常どおり抽選します（10〜100）。';

  @override
  String get adminSeniorDays => '落選が失効するまでの日数';

  @override
  String get adminSeniorDaysHelp => 'それより古い落選は数えません（7〜365）。';

  @override
  String get adminSeniorNoShow => '枠に来なかった人は 14 日間ブロックされます。スタッフが窓口で無断欠席を記録します。';

  @override
  String get adminSeniorNeedsId => '待ち順位方式では必須です。落選記録が本人に紐づきます。';

  @override
  String adminNumberRange(int min, int max) {
    return '$min から $max までの整数を入力してください';
  }

  @override
  String get aboutPlansTitle => 'プラン';

  @override
  String get aboutPlansBody => '組織がプランを選びます。利用者の登録は常に無料です。';

  @override
  String get aboutPlanFree => '先着順。';

  @override
  String get aboutPlanFair => '/ 月：抽選、重み付き抽選、検証可能な抽選、争奪なし、ボットも登録は 1 回。';

  @override
  String get aboutPlanSeniority => '/ 月：フェアの全機能に加え、何度も落選した人への枠保証と無断欠席のブロック。';

  @override
  String winSeniorityExplain(int after, int share) {
    return '待ち順位：$after 回連続で落選した人は今回枠が保証されます。枠の最大 $share% を最も長く待った人に、残りは抽選で割り当てます。';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 回待っています。',
      one: '1 回待っています。',
      zero: 'まだ落選したことはありません。',
    );
    return '$_temp0$after 回連続で落選すると、枠が保証されます。';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n / $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return '今回は枠保証の対象です（枠の最大 $share% を最も長く待った人に割り当てます）。';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '待ち順位 · $n 回待機',
      one: '待ち順位 · 1 回待機',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      '「待ち順位」と表示された行が先に並びます（落選回数の多い順）。その後は抽選スコア順です。検証でもこれを再計算します。';

  @override
  String get counterMarkNoShow => '無断欠席にする';

  @override
  String get counterNoShowTitle => '無断欠席にしますか？';

  @override
  String get counterNoShowBody =>
      '本人が来なかった場合にのみ使ってください。待ち順位方式では、このサービスを 14 日間利用できなくなります。';

  @override
  String get counterNoShowDone => '無断欠席にしました';

  @override
  String get counterNoShowFailed => '該当する予約がありません';
}
