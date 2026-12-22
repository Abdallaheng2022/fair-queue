// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appName => 'Foleni ya Haki';

  @override
  String get notConfigured =>
      'Toleo hili halina anwani ya seva.\nJenga upya ukitumia SUPABASE_URL na SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Nakili';

  @override
  String get copied => 'Imenakiliwa';

  @override
  String get retry => 'Jaribu tena';

  @override
  String get cancel => 'Ghairi';

  @override
  String get confirm => 'Thibitisha';

  @override
  String get language => 'Lugha';

  @override
  String get systemLanguage => 'Lugha ya kifaa';

  @override
  String get modeLottery => 'Bahati nasibu';

  @override
  String get modeWeighted => 'Bahati nasibu yenye uzito';

  @override
  String get modeFifo => 'Anayewahi kwanza huhudumiwa kwanza';

  @override
  String get modeLotteryHelp =>
      'Kila mtu hujisajili ndani ya kipindi, kisha bahati nasibu ambayo mtu yeyote anaweza kuithibitisha. Muda wa kujisajili haujalishi.';

  @override
  String get modeWeightedHelp =>
      'Kama bahati nasibu, lakini waliokosa katika vipindi vilivyopita hupata nafasi kubwa zaidi (hadi mara 5).';

  @override
  String get modeFifoHelp =>
      'Anayejisajili kwanza hupata miadi ya kwanza. Inafaa pale miadi inapotosha kwa wote.';

  @override
  String get errNotAllowed => 'Huna ruhusa ya kitendo hiki.';

  @override
  String get errWindowClosed => 'Kipindi cha usajili kimefungwa.';

  @override
  String get errWindowOpen =>
      'Huduma hii tayari ina kipindi kilicho wazi. Endesha droo yake kwanza.';

  @override
  String get errUserNotFound =>
      'Hakuna mtumiaji mwenye barua pepe hii. Lazima aingie kwenye programu mara moja kwanza.';

  @override
  String get errInvalidInput => 'Data si sahihi. Kagua sehemu.';

  @override
  String get errSignIn => 'Ingia kwanza.';

  @override
  String get errSlugTaken =>
      'Msimbo huu wa shirika umeshachukuliwa. Chagua mwingine.';

  @override
  String get errSlugFormat =>
      'Msimbo: herufi ndogo za Kiingereza, tarakimu na vistari, herufi 3 hadi 30.';

  @override
  String get errLogin => 'Barua pepe au nenosiri si sahihi.';

  @override
  String get errOffline => 'Hakuna muunganisho wa intaneti.';

  @override
  String errGeneric(String details) {
    return 'Hitilafu imetokea: $details';
  }

  @override
  String get modeSeniority => 'Bahati nasibu yenye ukongwe wa kusubiri';

  @override
  String get modeSeniorityHelp =>
      'Bahati nasibu, lakini aliyeshindwa mara kadhaa mfululizo hupata miadi iliyohakikishwa wakati ujao. Hakuna anayesubiri milele.';

  @override
  String get errPlanRequired =>
      'Njia hii ya ugawaji haimo kwenye mpango wa shirika lako. Pandisha mpango kwanza.';

  @override
  String get errNoShowPenalty =>
      'Ulikosa miadi yako ya mwisho, kwa hivyo huwezi kujisajili kwa huduma hii kwa siku chache.';

  @override
  String get errIdRequired =>
      'Hali ya ukongwe inahitaji sehemu ya kitambulisho (k.m. kitambulisho cha taifa) ili kila mtu ahesabiwe mara moja.';

  @override
  String get errPlanLimit =>
      'Umefikia kikomo cha mpango wako. Pandisha mpango ili kuongeza zaidi.';

  @override
  String get plansNameBusiness => 'Biashara';

  @override
  String get plansSuitsBusiness =>
      'Kwa vituo vikubwa vinavyohudumia maelfu ya wateja kila mwezi.';

  @override
  String plansMonthly(String n) {
    return 'Hadi usajili $n kwa mwezi';
  }

  @override
  String get plansMonthlyUnlimited => 'Usajili bila kikomo';

  @override
  String get plansVolumeNote =>
      'Bei inafuata ukubwa wako: wateja wanapozidi mpango wako, unahamia unaofuata. Hakuna mteja anayekataliwa.';

  @override
  String usageOf(String used, String limit) {
    return 'Mwezi huu: usajili $used kati ya $limit';
  }

  @override
  String usageUnlimited(String used) {
    return 'Mwezi huu: usajili $used';
  }

  @override
  String get usageNear =>
      'Umetumia sehemu kubwa ya mpango wako mwezi huu. Pandisha mpango ili kuendelea kufungua madirisha.';

  @override
  String usageGrace(String date) {
    return 'Umezidi kikomo cha mpango. Wateja bado wanaweza kujisajili, na unaweza kufungua madirisha mapya hadi $date. Baada ya hapo, pandisha mpango.';
  }

  @override
  String get usageBlocked =>
      'Umezidi kikomo cha mpango. Pandisha mpango ili kufungua madirisha mapya. Madirisha yaliyo wazi na miadi hayaathiriki.';

  @override
  String get errStoreUnavailable =>
      'Google Play haipatikani kwenye kifaa hiki. Sakinisha au sasisha Google Play, kisha ujaribu tena.';

  @override
  String get homeNavEntries => 'Miadi';

  @override
  String get homeNavOrgs => 'Mashirika';

  @override
  String get homeNavAbout => 'Kuhusu';

  @override
  String get aboutDeleteAccount => 'Futa akaunti yangu';

  @override
  String get aboutDeleteTitle => 'Futa akaunti yako?';

  @override
  String get aboutDeleteBody =>
      'Akaunti yako na usajili wako vitafutwa kabisa, pamoja na kila shirika ambalo wewe ni msimamizi pekee. Hili haliwezi kutenduliwa.';

  @override
  String get authTagline =>
      'Miadi bila kukimbizana wala madalali, kwa shirika lolote linalopanga miadi ya wateja.';

  @override
  String get authConfirmSent =>
      'Tumetuma kiungo cha uthibitisho kwenye barua pepe yako. Kifungue kwenye simu hii na programu itakuingiza.';

  @override
  String get authEmail => 'Barua pepe';

  @override
  String get authEmailInvalid => 'Barua pepe si sahihi';

  @override
  String get authPassword => 'Nenosiri';

  @override
  String authPasswordShort(int count) {
    return 'Angalau herufi $count';
  }

  @override
  String get authSignUp => 'Fungua akaunti';

  @override
  String get authSignIn => 'Ingia';

  @override
  String get authHaveAccount => 'Nina akaunti: ingia';

  @override
  String get authNoAccount => 'Sina akaunti: fungua';

  @override
  String get homeTabExplore => 'Tafuta';

  @override
  String get homeTabEntries => 'Miadi yangu';

  @override
  String get homeTabOrgs => 'Mashirika yangu';

  @override
  String get homeTabAbout => 'Kuhusu';

  @override
  String get homeExploreTitle => 'Tafuta shirika';

  @override
  String get homeExploreHero =>
      'Habari! Weka msimbo wa shirika ili kuona huduma zake na kujisajili.';

  @override
  String get homeEnterCode => 'Weka msimbo wa shirika';

  @override
  String get homeEnterCodeHelp =>
      'Shirika hukupa msimbo kama clinic-sami, au msimbo wa QR wa kuchanganua.';

  @override
  String get homeOpen => 'Fungua';

  @override
  String get homeExploreNote =>
      'Programu ya jumla kwa shirika lolote, yenye manufaa zaidi mahitaji yanapozidi miadi iliyopo. Maelezo katika \"Kuhusu\".';

  @override
  String get homeEntriesHero => 'Kila miadi uliyojisajili na matokeo yake.';

  @override
  String get homeEntriesEmpty => 'Bado hujajisajili kwa miadi yoyote.';

  @override
  String get homeStatusCancelled => 'Imeghairiwa';

  @override
  String homeStatusRegistered(String time) {
    return 'Umesajiliwa · droo $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Miadi yako: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Orodha ya kusubiri · nafasi yako $rank';
  }

  @override
  String get homeOrgsHero => 'Mashirika unayosimamia au unayofanyia kazi.';

  @override
  String get homeRoleAdmin => 'Msimamizi';

  @override
  String get homeRoleStaff => 'Mfanyakazi';

  @override
  String get homeOrgsEmpty =>
      'Husimamii shirika lolote. Ukipanga miadi kwa wateja, unda lako.';

  @override
  String get homeCreateOrg => 'Unda shirika jipya';

  @override
  String get aboutHero =>
      'Miadi ya haki: bila kukimbizana, bila roboti, bila madalali.';

  @override
  String get aboutWhoTitle => 'Programu hii ni ya nani?';

  @override
  String get aboutWhoBody =>
      'Shirika lolote linalopanga miadi kwa wateja: kliniki, chuo kikuu, kituo cha mafunzo, duka, ofisi ya huduma au taasisi ya serikali.';

  @override
  String get aboutWhereTitle => 'Inasaidia zaidi wapi?';

  @override
  String get aboutWhereBody =>
      'Mahitaji yanapozidi miadi iliyopo, watu hukimbizana katika sekunde ya kwanza, roboti hunyakua miadi na madalali huiuza upya:';

  @override
  String get aboutWhereList =>
      '• Daktari aliyejaa kwa miezi\n• Usajili wa kozi wenye nafasi chache\n• Uzinduzi wa bidhaa chache\n• Huduma ya umma yenye msongamano';

  @override
  String get aboutWhenNotTitle => 'Ni lini huihitaji?';

  @override
  String get aboutWhenNotBody =>
      'Ikiwa miadi inatosha kwa wote, programu yoyote ya kawaida ya kuweka miadi inatosha. Unaweza pia kuchagua \"anayewahi kwanza huhudumiwa kwanza\" hapa na itafanya kazi kama uwekaji wa kawaida.';

  @override
  String get aboutHowTitle => 'Inafanyaje kazi?';

  @override
  String get aboutHowBody =>
      '1. Shirika hufungua kipindi cha usajili na kuchapisha alama ya kidole ya namba ya siri kabla usajili haujaanza.\n2. Kila mtu hujisajili mara moja, wakati wowote ndani ya kipindi. Kasi haisaidii.\n3. Baada ya kufunga, droo hufanyika na siri hufichuliwa, hivyo mtu yeyote anaweza kurudia hesabu kwenye simu yake na kupata matokeo yale yale.\n4. Miadi ni ya mwenyewe na haiwezi kuhamishwa. Ikighairiwa, huenda moja kwa moja kwa anayefuata.';

  @override
  String get aboutFairTitle =>
      'Kwa nini si anayewahi kwanza? Je, bahati nasibu ni ya haki?';

  @override
  String get aboutFairBody =>
      '• Miadi inapokuwa michache kuliko waombaji, anayewahi kwanza huwanufaisha roboti, intaneti yenye kasi zaidi na madalali wanaonyakua kila miadi katika sekunde ya kwanza na kuiuza upya.\n• Katika bahati nasibu, kila anayejisajili kabla ya tarehe ya mwisho ana nafasi sawa kabisa. Kujisajili mapema hakupatii chochote na kujisajili baadaye hakukupotezei chochote; tarehe ya mwisho iko wazi kwa umma.\n• Katika hali yenye uzito, waliokosa awali hupata nafasi za ziada, hadi mara 5.\n• Mtu yeyote anaweza kuthibitisha droo mwenyewe.\n• Ikiwa miadi inatosha kwa wote, shirika linaweza kuchagua \"anayewahi kwanza huhudumiwa kwanza\".';

  @override
  String get aboutSignOut => 'Ondoka';

  @override
  String get orgTitle => 'Shirika';

  @override
  String get orgNotFound => 'Hakuna shirika lenye msimbo huu.';

  @override
  String get orgYouAdmin => 'Unasimamia shirika hili';

  @override
  String get orgYouStaff => 'Unafanya kazi katika shirika hili';

  @override
  String get orgManage => 'Simamia shirika na huduma';

  @override
  String get orgNoServices => 'Bado hakuna huduma.';

  @override
  String get orgNoWindow => 'Hakuna kipindi cha usajili kwa sasa';

  @override
  String orgDrawn(String slots) {
    return 'Droo imefanyika · miadi $slots';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Usajili uko wazi hadi $time · miadi $slots · $count wamesajiliwa';
  }

  @override
  String get orgClosed => 'Usajili umeisha · inasubiri droo';

  @override
  String get orgOpen => 'Wazi';

  @override
  String get orgClosedChip => 'Imefungwa';

  @override
  String get winTitle => 'Miadi';

  @override
  String get winDrawn => 'Droo imefanyika';

  @override
  String get winOpen => 'Usajili uko wazi';

  @override
  String get winClosed => 'Usajili umefungwa';

  @override
  String winClosesAt(String time) {
    return 'Usajili unafungwa: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Usajili ulifungwa: $time';
  }

  @override
  String get winCommitLabel =>
      'Alama ya kidole ya namba ya siri, iliyochapishwa kabla ya usajili';

  @override
  String get winCloseAndAssign => 'Funga usajili na ugawe miadi';

  @override
  String get winCloseAndDraw => 'Funga usajili na uendeshe droo';

  @override
  String get winDrawConfirmTitle => 'Endesha droo?';

  @override
  String get winDrawConfirmBody =>
      'Usajili utafungwa mara moja. Hili haliwezi kutenduliwa.';

  @override
  String get winDrawDone => 'Droo imekamilika';

  @override
  String get winCounterCheck => 'Ukaguzi kaunta';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Akaunti hii au $idLabel tayari imesajiliwa. Usajili mmoja kwa kila mtu.';
  }

  @override
  String get winIdentifier => 'kitambulisho';

  @override
  String get winClosedNotRegistered =>
      'Usajili umefungwa. Hukujisajili katika kipindi hiki.';

  @override
  String get winRegisterOnce => 'Jisajili mara moja';

  @override
  String get winNoRush =>
      'Hakuna haja ya kuharakisha: wa kwanza kujisajili ni sawa na wa mwisho.';

  @override
  String get winFullName => 'Jina kamili';

  @override
  String get winEnterName => 'Weka jina lako';

  @override
  String get winIdentHelper =>
      'Huhifadhiwa kama alama ya kidole iliyosimbwa, si kama namba. Utaombwa kaunta.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Weka $idLabel';
  }

  @override
  String get winRegister => 'Jisajili';

  @override
  String get winYouCancelled => 'Umeghairi usajili wako katika kipindi hiki.';

  @override
  String get winCancelConfirmTitle => 'Ghairi usajili?';

  @override
  String get winCancelLoseSlot =>
      'Miadi yako itaenda kwa anayefuata na haiwezi kurejeshwa.';

  @override
  String get winCancelNoDraw => 'Hutashiriki katika droo.';

  @override
  String get winCancelled => 'Imeghairiwa';

  @override
  String get winCancelMine => 'Ghairi usajili wangu';

  @override
  String get winYouAreRegistered => 'Umesajiliwa';

  @override
  String winDrawAfter(String time) {
    return 'Droo itafanyika baada ya $time. Rudi wakati huo kuona matokeo yako.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Una nafasi $count kwa sababu hukushinda katika vipindi vilivyopita.',
      one: 'Una nafasi 1',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Uko kwenye orodha ya kusubiri';

  @override
  String winWaitlistRank(int rank) {
    return 'Nafasi yako ni $rank. Mtu aliye mbele yako akighairi, miadi yake inakuja kwako moja kwa moja.';
  }

  @override
  String get winYouGotSlot => 'Una miadi';

  @override
  String get winShowCode =>
      'Onyesha msimbo huu kaunta. Hauwezi kuhamishiwa mtu mwingine.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Onyesha msimbo huu pamoja na $idLabel chako kaunta. Hauwezi kuhamishiwa mtu mwingine.';
  }

  @override
  String get winStatAttempts => 'Maombi yaliyotumwa';

  @override
  String get winStatRegistered => 'Waliosajiliwa';

  @override
  String get winStatRejected => 'Marudio yaliyokataliwa';

  @override
  String get winStatSlots => 'Miadi inayopatikana';

  @override
  String get winBoardTitle => 'Matokeo ya umma';

  @override
  String get winBoardHint =>
      'Bonyeza jina kwa muda mrefu ili kughairi miadi yake (k.m. hakufika).';

  @override
  String get winBoardEmpty => 'Hakuna aliyejisajili.';

  @override
  String get winStatusCancelled => 'Imeghairiwa';

  @override
  String get winStatusWaitlist => 'Orodha ya kusubiri';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nafasi $count',
      one: 'nafasi 1',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Wewe';

  @override
  String winCancelEntryTitle(String name) {
    return 'Ghairi miadi ya $name?';
  }

  @override
  String get winCancelEntryBody => 'Itaenda kwa anayefuata.';

  @override
  String get winVerifyBadCommit =>
      'Namba ya siri hailingani na alama ya kidole iliyochapishwa kabla ya usajili.';

  @override
  String get winVerifyOk =>
      'Namba ya siri inalingana na alama ya kidole, na mpangilio uliokokotolewa kwenye simu yako unalingana kabisa na uliochapishwa.';

  @override
  String get winVerifyBadOrder =>
      'Namba ya siri ni sahihi, lakini mpangilio uliochapishwa haulingani na hesabu!';

  @override
  String get winVerifyTitle => 'Usimwamini mtu yeyote: thibitisha mwenyewe';

  @override
  String get winVerifyBody =>
      'Hii ndiyo namba ya siri iliyofichuliwa baada ya droo. Simu yako hukokotoa mpangilio kutoka kwayo bila kuuliza seva.';

  @override
  String get winVerifyButton => 'Kokotoa upya kwenye simu yangu';

  @override
  String get counterTitle => 'Ukaguzi kaunta';

  @override
  String get counterCode => 'Msimbo wa miadi';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel kilichoonyeshwa';
  }

  @override
  String get counterCheck => 'Kagua';

  @override
  String get counterValid => 'Miadi halali';

  @override
  String get counterNoMatch =>
      'Hakuna mlingano: msimbo si sahihi, umeghairiwa, au si wa mtu huyu.';

  @override
  String get adminNewOrg => 'Shirika jipya';

  @override
  String get adminNewOrgIntro =>
      'Programu inafaa kwa shirika lolote linalopanga miadi. Inasaidia zaidi mahitaji ya miadi yako yanapozidi uwezo wako: bahati nasibu inakomesha kukimbizana, uwekaji wa roboti na uuzaji upya wa miadi.';

  @override
  String get adminOrgDetails => 'Maelezo ya shirika';

  @override
  String get adminOrgName => 'Jina la shirika';

  @override
  String get adminOrgNameHint => 'Kliniki ya Dkt. Sami';

  @override
  String get adminEnterName => 'Weka jina';

  @override
  String get adminShareCode => 'Msimbo wa kushiriki';

  @override
  String get adminShareCodeHelper => 'Wateja huandika msimbo huu';

  @override
  String get adminSlugInvalid =>
      'Herufi ndogo za Kiingereza, tarakimu na vistari (3–30)';

  @override
  String get adminShortDescOptional => 'Maelezo mafupi (si lazima)';

  @override
  String get adminCreate => 'Unda';

  @override
  String get adminShareTitle => 'Shiriki shirika lako na wateja';

  @override
  String get adminShareHint =>
      'Wateja huandika msimbo huu katika \"Tafuta shirika\".';

  @override
  String get adminServices => 'Huduma';

  @override
  String get adminNoServices => 'Bado hakuna huduma';

  @override
  String get adminEdit => 'Hariri';

  @override
  String get adminOpenWindowTooltip => 'Fungua kipindi cha usajili';

  @override
  String get adminAddService => 'Ongeza huduma';

  @override
  String get adminTeam => 'Timu';

  @override
  String get adminTeamHelp =>
      'Wafanyakazi hukagua miadi kaunta na kughairi wasiofika. Wasimamizi husimamia kila kitu. Mtu lazima aingie kwenye programu mara moja kabla ya kuongezwa.';

  @override
  String get adminEmail => 'Barua pepe';

  @override
  String get adminRoleStaff => 'Mfanyakazi';

  @override
  String get adminRoleAdmin => 'Msimamizi';

  @override
  String get adminRoleCustomer => 'Mteja';

  @override
  String get adminAdded => 'Imeongezwa';

  @override
  String get adminAdd => 'Ongeza';

  @override
  String get adminNewService => 'Huduma mpya';

  @override
  String get adminEditService => 'Hariri huduma';

  @override
  String get adminServiceDetails => 'Maelezo ya huduma';

  @override
  String get adminServiceName => 'Jina la huduma';

  @override
  String get adminServiceNameHint => 'Ziara ya kwanza';

  @override
  String get adminBranchOptional => 'Tawi au mahali (si lazima)';

  @override
  String get adminDescOptional => 'Maelezo (si lazima)';

  @override
  String get adminAllocationMode => 'Jinsi miadi inavyogawiwa';

  @override
  String get adminPreventDuplicates => 'Zuia usajili wa marudio';

  @override
  String get adminPreventDuplicatesHelp =>
      'Kila mara: usajili mmoja kwa kila akaunti. Unaweza pia kuhitaji namba inayokaguliwa kaunta, ili mtu mmoja asijisajili kwa akaunti kadhaa.';

  @override
  String get adminRequireId => 'Muombe mteja namba ya kitambulisho';

  @override
  String get adminFieldName => 'Jina la sehemu';

  @override
  String get adminFieldNameHint =>
      'Namba ya kitambulisho, namba ya faili, namba ya mwanafunzi…';

  @override
  String get adminEnterFieldName => 'Weka jina la sehemu';

  @override
  String get adminSave => 'Hifadhi';

  @override
  String get adminSaved => 'Imehifadhiwa';

  @override
  String adminWindowTitle(String name) {
    return 'Kipindi: $name';
  }

  @override
  String get adminWhenCloses => 'Usajili unafungwa lini?';

  @override
  String get adminFifoCloseHint =>
      'Unaweza pia kugawa miadi mapema kutoka ukurasa wa kipindi.';

  @override
  String get adminLotteryCloseHint =>
      'Kisha bonyeza \"Endesha droo\" kwenye ukurasa wa kipindi. Unaweza pia kuiendesha mapema.';

  @override
  String get adminSlotsToHandOut => 'Miadi ya kugawa';

  @override
  String adminFromDay(String date) {
    return 'Kuanzia $date';
  }

  @override
  String get adminDaysCount => 'Idadi ya siku';

  @override
  String adminFromTime(String time) {
    return 'Kuanzia $time';
  }

  @override
  String adminToTime(String time) {
    return 'Hadi $time';
  }

  @override
  String get adminSlotLength => 'Muda wa miadi';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dakika $count',
      one: 'dakika 1',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jumla: miadi $count',
      one: 'Jumla: miadi 1',
      zero: 'Hakuna miadi',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Miadi ya kwanza lazima iwe baada ya usajili kufungwa.';

  @override
  String adminMaxSlots(int max) {
    return 'Miadi isiyozidi $max kwa kila kipindi.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count zaidi';
  }

  @override
  String get adminRegistrationOpened => 'Usajili umefunguliwa';

  @override
  String get adminOpenAndPublish =>
      'Fungua usajili na uchapishe alama ya kidole ya siri';

  @override
  String get plansNameFree => 'Bure';

  @override
  String get plansNameFair => 'Haki';

  @override
  String get plansNameSeniority => 'Ukongwe';

  @override
  String get plansTitle => 'Mipango na bei';

  @override
  String get plansHero =>
      'Shirika hulipia mpango. Wateja hujisajili bure kila wakati.';

  @override
  String plansCurrentIs(String plan) {
    return 'Mpango wa sasa: $plan';
  }

  @override
  String get plansCurrent => 'Mpango wa sasa';

  @override
  String get plansUpgrade => 'Pandisha';

  @override
  String get plansChoose => 'Chagua';

  @override
  String plansUpgraded(String plan) {
    return 'Shirika lako sasa liko kwenye mpango wa $plan';
  }

  @override
  String get plansFreePrice => 'Bure';

  @override
  String plansPerMonth(String price) {
    return '$price / mwezi';
  }

  @override
  String get plansSuitsFree =>
      'Kwa maeneo ambayo mahitaji mara chache huzidi miadi: anayewahi kwanza huhudumiwa kwanza.';

  @override
  String get plansSuitsFair =>
      'Kwa maeneo yenye watu wengi wanaoshindania miadi: bahati nasibu ya haki inayoweza kukaguliwa inamaliza mashindano na boti.';

  @override
  String get plansSuitsSeniority =>
      'Kwa miadi michache ambapo baadhi huendelea kushindwa: waliosubiri muda mrefu zaidi hupata zamu iliyohakikishwa.';

  @override
  String get plansFeatFifo => 'Anayewahi kwanza huhudumiwa kwanza';

  @override
  String get plansFeatOneEntry => 'Usajili mmoja kwa kila kitambulisho';

  @override
  String get plansFeatSlotOwner =>
      'Miadi imefungwa kwa mmiliki wake, hukaguliwa kaunta';

  @override
  String get plansFeatReassign =>
      'Miadi iliyoghairiwa hugawiwa upya kiotomatiki';

  @override
  String get plansFeatLottery =>
      'Bahati nasibu: hakuna mashindano sekunde ya kufunguliwa';

  @override
  String get plansFeatWeighted =>
      'Bahati nasibu yenye uzito (makundi ya kipaumbele hupata nafasi zaidi)';

  @override
  String get plansFeatVerifiable => 'Droo inayoweza kukaguliwa na mtu yeyote';

  @override
  String get plansFeatNoSprint =>
      'Hakuna kukimbizana sekunde usajili unapofunguliwa';

  @override
  String get plansFeatBots => 'Boti hupata usajili mmoja tu, kama kila mtu';

  @override
  String get plansFeatSeniority =>
      'Bahati nasibu yenye ukongwe wa kusubiri: baada ya kushindwa mara N mfululizo, miadi iliyohakikishwa';

  @override
  String get plansFeatNoShow => 'Wasiofika huzuiwa kwa siku 14';

  @override
  String get plansCompareTitle => 'Ulinganisho wa haki';

  @override
  String get plansRowPrice => 'Usajili bure kwa wateja';

  @override
  String get plansRowOneEntry => 'Usajili mmoja kwa kila mtu';

  @override
  String get plansRowNoRace => 'Hakuna mashindano ya sekunde ya kwanza';

  @override
  String get plansRowBots => 'Boti hazina faida';

  @override
  String get plansRowVerifiable => 'Matokeo yanaweza kukaguliwa';

  @override
  String get plansRowPriority => 'Huwatuza waliosubiri';

  @override
  String get plansRowLosers =>
      'Miadi iliyohakikishwa baada ya kushindwa mara kwa mara';

  @override
  String get plansRowNoShow => 'Adhabu kwa wasiofika';

  @override
  String get plansCompareLegend =>
      '✓ imejumuishwa · ◐ kwa sehemu (bahati nasibu yenye uzito hutoa nafasi zaidi, si uhakika) · ✗ haijajumuishwa';

  @override
  String get plansNote =>
      'Wateja hujisajili bure kila wakati. Usajili wa malipo husasishwa kila mwezi kupitia Google Play na unaweza kughairiwa wakati wowote.';

  @override
  String get plansTestMode => 'Hali ya majaribio: hakuna malipo halisi';

  @override
  String get adminPlanTitle => 'Mpango';

  @override
  String get adminPlanHelp =>
      'Mpango wako huamua njia za ugawaji ambazo huduma zako zinaweza kutumia.';

  @override
  String get adminPlansButton => 'Mipango na bei';

  @override
  String adminNeedsPlan(String plan) {
    return 'inahitaji $plan';
  }

  @override
  String get adminSeniorTitle => 'Ukongwe wa kusubiri';

  @override
  String get adminSeniorAfter =>
      'Mara za kushindwa kabla ya miadi iliyohakikishwa';

  @override
  String get adminSeniorAfterHelp =>
      'Aliyeshindwa droo nyingi hivi mfululizo hupata miadi kwanza (2–10).';

  @override
  String get adminSeniorShare => '% ya juu ya miadi iliyohakikishwa';

  @override
  String get adminSeniorShareHelp =>
      'Iliyobaki hupigiwa bahati nasibu kama kawaida (10–100).';

  @override
  String get adminSeniorDays => 'Siku kabla mara za kushindwa kuisha muda';

  @override
  String get adminSeniorDaysHelp =>
      'Kushindwa kwa zamani zaidi hakuhesabiwi tena (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Wanaokosa miadi yao huzuiwa kwa siku 14; wafanyakazi huweka alama ya kutofika kaunta.';

  @override
  String get adminSeniorNeedsId =>
      'Inahitajika kwa ukongwe, ili kushindwa kumfuate mtu.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Weka namba kamili kutoka $min hadi $max';
  }

  @override
  String get aboutPlansTitle => 'Mipango';

  @override
  String get aboutPlansBody =>
      'Mashirika huchagua mpango; wateja hujisajili bure kila wakati.';

  @override
  String get aboutPlanFree => 'anayewahi kwanza huhudumiwa kwanza.';

  @override
  String get aboutPlanFair =>
      'kwa mwezi: bahati nasibu, bahati nasibu yenye uzito, droo inayokaguliwa, hakuna mashindano, boti hupata usajili mmoja.';

  @override
  String get aboutPlanSeniority =>
      'kwa mwezi: kila kitu cha Haki pamoja na miadi iliyohakikishwa baada ya kushindwa mara kwa mara na kuzuia wasiofika.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Ukongwe wa kusubiri: yeyote aliyeshindwa droo $after mfululizo hupata miadi iliyohakikishwa wakati huu. Hadi $share% ya miadi huenda kwa waliosubiri muda mrefu zaidi, iliyobaki kwa bahati nasibu.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Umesubiri raundi $n.',
      one: 'Umesubiri raundi 1.',
      zero: 'Bado hujashindwa droo yoyote.',
    );
    return '$_temp0 Baada ya kushindwa mara $after mfululizo, miadi yako imehakikishwa.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n kati ya $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Unastahili miadi iliyohakikishwa raundi hii (hadi $share% ya miadi huenda kwa waliosubiri muda mrefu zaidi).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ukongwe · amesubiri raundi $n',
      one: 'Ukongwe · amesubiri raundi 1',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Safu zenye alama ya Ukongwe hupangwa kwanza (walioshindwa mara nyingi zaidi kwanza), kisha wengine wote kwa alama ya bahati nasibu. Ukaguzi hukokotoa hili pia upya.';

  @override
  String get counterMarkNoShow => 'Weka alama hakufika';

  @override
  String get counterNoShowTitle => 'Weka alama hakufika?';

  @override
  String get counterNoShowBody =>
      'Tumia hii tu ikiwa mtu hakuja. Katika hali ya ukongwe atazuiwa kwenye huduma hii kwa siku 14.';

  @override
  String get counterNoShowDone => 'Imewekwa alama hakufika';

  @override
  String get counterNoShowFailed =>
      'Hakuna miadi inayolingana ya kuwekea alama';
}
