// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'निष्पक्ष कतार';

  @override
  String get notConfigured =>
      'इस बिल्ड में सर्वर का पता नहीं है।\nSUPABASE_URL और SUPABASE_ANON_KEY के साथ फिर से बनाएँ।';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get language => 'भाषा';

  @override
  String get systemLanguage => 'डिवाइस की भाषा';

  @override
  String get modeLottery => 'लॉटरी';

  @override
  String get modeWeighted => 'भारित लॉटरी';

  @override
  String get modeFifo => 'पहले आओ, पहले पाओ';

  @override
  String get modeLotteryHelp =>
      'सभी एक अवधि में रजिस्टर करते हैं, फिर लॉटरी होती है जिसे कोई भी जाँच सकता है। रजिस्टर करने का समय मायने नहीं रखता।';

  @override
  String get modeWeightedHelp =>
      'लॉटरी जैसा ही, पर जो पिछली विंडो में हार गए उन्हें ज़्यादा मौका मिलता है (5 गुना तक)।';

  @override
  String get modeFifoHelp =>
      'जो पहले रजिस्टर करे उसे पहला स्लॉट मिलता है। तब उपयुक्त जब सबके लिए पर्याप्त स्लॉट हों।';

  @override
  String get errNotAllowed => 'आपको इस कार्य की अनुमति नहीं है।';

  @override
  String get errWindowClosed => 'रजिस्ट्रेशन विंडो बंद है।';

  @override
  String get errWindowOpen =>
      'इस सेवा की एक विंडो पहले से खुली है। पहले उसकी लॉटरी चलाएँ।';

  @override
  String get errUserNotFound =>
      'इस ईमेल का कोई उपयोगकर्ता नहीं। उन्हें पहले एक बार ऐप में साइन इन करना होगा।';

  @override
  String get errInvalidInput => 'अमान्य डेटा। फ़ील्ड जाँचें।';

  @override
  String get errSignIn => 'पहले साइन इन करें।';

  @override
  String get errSlugTaken =>
      'यह संगठन कोड पहले से लिया जा चुका है। कोई और चुनें।';

  @override
  String get errSlugFormat =>
      'कोड: छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न, 3 से 30 वर्ण।';

  @override
  String get errLogin => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get errOffline => 'इंटरनेट कनेक्शन नहीं है।';

  @override
  String errGeneric(String details) {
    return 'कुछ गलत हो गया: $details';
  }

  @override
  String get modeSeniority => 'प्रतीक्षा वरिष्ठता वाली लॉटरी';

  @override
  String get modeSeniorityHelp =>
      'लॉटरी, पर जो लगातार कई बार हारा हो उसे अगली बार पक्का स्लॉट मिलता है। कोई हमेशा इंतज़ार नहीं करता।';

  @override
  String get errPlanRequired =>
      'यह आवंटन मोड आपके संगठन के प्लान में नहीं है। पहले प्लान अपग्रेड करें।';

  @override
  String get errNoShowPenalty =>
      'आप अपने पिछले अपॉइंटमेंट पर नहीं आए, इसलिए कुछ दिनों तक इस सेवा के लिए रजिस्टर नहीं कर सकते।';

  @override
  String get errIdRequired =>
      'वरिष्ठता मोड के लिए एक ID फ़ील्ड (जैसे आधार नंबर) चाहिए ताकि हर व्यक्ति एक बार गिना जाए।';

  @override
  String get errPlanLimit =>
      'आप अपने प्लान की सीमा तक पहुँच गए हैं। और जोड़ने के लिए प्लान अपग्रेड करें।';

  @override
  String get plansNameBusiness => 'बिज़नेस';

  @override
  String get plansSuitsBusiness =>
      'बड़े केंद्रों के लिए जो हर महीने हज़ारों ग्राहकों को सेवा देते हैं।';

  @override
  String plansMonthly(String n) {
    return 'हर महीने $n पंजीकरण तक';
  }

  @override
  String get plansMonthlyUnlimited => 'असीमित पंजीकरण';

  @override
  String get plansVolumeNote =>
      'कीमत आपके आकार के साथ बढ़ती है: जब ग्राहक आपके प्लान से ज़्यादा हों, तो आप अगले प्लान पर जाते हैं। किसी ग्राहक को कभी लौटाया नहीं जाता।';

  @override
  String usageOf(String used, String limit) {
    return 'इस महीने: $limit में से $used पंजीकरण';
  }

  @override
  String usageUnlimited(String used) {
    return 'इस महीने: $used पंजीकरण';
  }

  @override
  String get usageNear =>
      'आपने इस महीने अपने प्लान का ज़्यादातर हिस्सा इस्तेमाल कर लिया है। विंडो खोलते रहने के लिए प्लान अपग्रेड करें।';

  @override
  String usageGrace(String date) {
    return 'आप प्लान की सीमा पार कर चुके हैं। ग्राहक अब भी पंजीकरण कर सकते हैं, और आप $date तक नई विंडो खोल सकते हैं। उसके बाद प्लान अपग्रेड करें।';
  }

  @override
  String get usageBlocked =>
      'आप प्लान की सीमा पार कर चुके हैं। नई विंडो खोलने के लिए प्लान अपग्रेड करें। खुली विंडो और बुकिंग पर कोई असर नहीं पड़ता।';

  @override
  String get errStoreUnavailable =>
      'इस डिवाइस पर Google Play उपलब्ध नहीं है। Google Play इंस्टॉल या अपडेट करें, फिर दोबारा कोशिश करें।';

  @override
  String get homeNavEntries => 'बुकिंग';

  @override
  String get homeNavOrgs => 'संगठन';

  @override
  String get homeNavAbout => 'परिचय';

  @override
  String get aboutDeleteAccount => 'मेरा खाता हटाएँ';

  @override
  String get aboutDeleteTitle => 'खाता हटाएँ?';

  @override
  String get aboutDeleteBody =>
      'आपका खाता और पंजीकरण हमेशा के लिए हट जाएँगे, साथ ही हर वह संगठन जिसके आप अकेले एडमिन हैं। इसे वापस नहीं किया जा सकता।';

  @override
  String get authTagline =>
      'बिना होड़ और बिना दलालों के अपॉइंटमेंट, हर उस संगठन के लिए जो ग्राहकों को समय देता है।';

  @override
  String get authConfirmSent =>
      'हमने आपके ईमेल पर पुष्टि लिंक भेजा है। इसे इसी फ़ोन पर खोलें, ऐप आपको साइन इन कर देगा।';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authEmailInvalid => 'अमान्य ईमेल';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String authPasswordShort(int count) {
    return 'कम से कम $count वर्ण';
  }

  @override
  String get authSignUp => 'खाता बनाएँ';

  @override
  String get authSignIn => 'साइन इन करें';

  @override
  String get authHaveAccount => 'मेरा खाता है: साइन इन करें';

  @override
  String get authNoAccount => 'अभी खाता नहीं: बनाएँ';

  @override
  String get homeTabExplore => 'खोजें';

  @override
  String get homeTabEntries => 'मेरी बुकिंग';

  @override
  String get homeTabOrgs => 'मेरे संगठन';

  @override
  String get homeTabAbout => 'परिचय';

  @override
  String get homeExploreTitle => 'संगठन खोजें';

  @override
  String get homeExploreHero =>
      'नमस्ते! किसी संगठन का कोड डालें ताकि उसकी सेवाएँ देखें और रजिस्टर करें।';

  @override
  String get homeEnterCode => 'संगठन कोड डालें';

  @override
  String get homeEnterCodeHelp =>
      'संगठन आपको clinic-sami जैसा कोड या स्कैन करने के लिए QR कोड देता है।';

  @override
  String get homeOpen => 'खोलें';

  @override
  String get homeExploreNote =>
      'हर संगठन के लिए एक सामान्य ऐप, सबसे उपयोगी जब माँग उपलब्ध स्लॉट से ज़्यादा हो। विवरण \"परिचय\" में।';

  @override
  String get homeEntriesHero =>
      'हर अपॉइंटमेंट जिसके लिए आपने रजिस्टर किया, और उसका परिणाम।';

  @override
  String get homeEntriesEmpty =>
      'आपने अभी तक किसी अपॉइंटमेंट के लिए रजिस्टर नहीं किया है।';

  @override
  String get homeStatusCancelled => 'रद्द';

  @override
  String homeStatusRegistered(String time) {
    return 'रजिस्टर्ड · लॉटरी $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'आपका अपॉइंटमेंट: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'प्रतीक्षा सूची · आपका स्थान $rank';
  }

  @override
  String get homeOrgsHero =>
      'वे संगठन जिन्हें आप चलाते हैं या जहाँ आप काम करते हैं।';

  @override
  String get homeRoleAdmin => 'एडमिन';

  @override
  String get homeRoleStaff => 'स्टाफ़';

  @override
  String get homeOrgsEmpty =>
      'आप किसी संगठन का प्रबंधन नहीं करते। अगर आप ग्राहकों को अपॉइंटमेंट देते हैं, तो अपना संगठन बनाएँ।';

  @override
  String get homeCreateOrg => 'नया संगठन बनाएँ';

  @override
  String get aboutHero => 'निष्पक्ष अपॉइंटमेंट: न होड़, न बॉट, न दलाल।';

  @override
  String get aboutWhoTitle => 'यह ऐप किसके लिए है?';

  @override
  String get aboutWhoBody =>
      'हर वह संगठन जो ग्राहकों को अपॉइंटमेंट देता है: क्लिनिक, विश्वविद्यालय, प्रशिक्षण केंद्र, दुकान, सेवा कार्यालय या सरकारी विभाग।';

  @override
  String get aboutWhereTitle => 'यह सबसे ज़्यादा कहाँ मदद करता है?';

  @override
  String get aboutWhereBody =>
      'जब माँग उपलब्ध स्लॉट से ज़्यादा हो, लोग पहले सेकंड में होड़ करते हैं, बॉट स्लॉट हथिया लेते हैं और दलाल उन्हें दोबारा बेचते हैं:';

  @override
  String get aboutWhereList =>
      '• ऐसा डॉक्टर जिसकी बुकिंग महीनों तक भरी हो\n• सीमित सीटों वाले कोर्स में पंजीकरण\n• किसी उत्पाद की सीमित बिक्री\n• भीड़भाड़ वाली सरकारी सेवा';

  @override
  String get aboutWhenNotTitle => 'आपको इसकी ज़रूरत कब नहीं?';

  @override
  String get aboutWhenNotBody =>
      'अगर आपके स्लॉट सबके लिए काफ़ी हैं, तो कोई भी सामान्य बुकिंग ऐप चलेगा। आप यहाँ \"पहले आओ, पहले पाओ\" भी चुन सकते हैं, यह सामान्य बुकिंग की तरह काम करेगा।';

  @override
  String get aboutHowTitle => 'यह कैसे काम करता है?';

  @override
  String get aboutHowBody =>
      '1. संगठन रजिस्ट्रेशन विंडो खोलता है और रजिस्ट्रेशन शुरू होने से पहले एक गुप्त संख्या का फ़िंगरप्रिंट प्रकाशित करता है।\n2. हर कोई विंडो के दौरान कभी भी एक बार रजिस्टर करता है। तेज़ी से कोई फ़ायदा नहीं।\n3. बंद होने के बाद लॉटरी चलती है और रहस्य खोल दिया जाता है, ताकि कोई भी अपने फ़ोन पर गणना दोहराकर वही परिणाम पा सके।\n4. अपॉइंटमेंट अपने मालिक का होता है और ट्रांसफ़र नहीं हो सकता। रद्द होने पर यह अपने आप कतार में अगले व्यक्ति को चला जाता है।';

  @override
  String get aboutFairTitle =>
      'पहले आओ पहले पाओ क्यों नहीं? क्या लॉटरी निष्पक्ष है?';

  @override
  String get aboutFairBody =>
      '• जब स्लॉट आवेदकों से कम हों, तो \"पहले आओ\" बॉट, तेज़ इंटरनेट और उन दलालों को फ़ायदा देता है जो पहले सेकंड में सारे स्लॉट लेकर दोबारा बेचते हैं।\n• लॉटरी में समय-सीमा से पहले रजिस्टर करने वाले हर व्यक्ति का मौका बिल्कुल बराबर है। जल्दी रजिस्टर करने से कुछ नहीं मिलता और देर से कुछ नहीं खोता; समय-सीमा सार्वजनिक है।\n• भारित मोड में पहले हारने वालों को अतिरिक्त मौके मिलते हैं, 5 गुना तक।\n• कोई भी खुद लॉटरी की जाँच कर सकता है।\n• अगर सबके लिए पर्याप्त स्लॉट हों, तो संगठन \"पहले आओ, पहले पाओ\" चुन सकता है।';

  @override
  String get aboutSignOut => 'साइन आउट';

  @override
  String get orgTitle => 'संगठन';

  @override
  String get orgNotFound => 'इस कोड का कोई संगठन नहीं।';

  @override
  String get orgYouAdmin => 'आप इस संगठन के एडमिन हैं';

  @override
  String get orgYouStaff => 'आप इस संगठन में काम करते हैं';

  @override
  String get orgManage => 'संगठन और सेवाएँ प्रबंधित करें';

  @override
  String get orgNoServices => 'अभी कोई सेवा नहीं।';

  @override
  String get orgNoWindow => 'अभी कोई रजिस्ट्रेशन विंडो नहीं';

  @override
  String orgDrawn(String slots) {
    return 'लॉटरी हो गई · $slots स्लॉट';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'रजिस्ट्रेशन $time तक खुला · $slots स्लॉट · $count रजिस्टर्ड';
  }

  @override
  String get orgClosed => 'रजिस्ट्रेशन समाप्त · लॉटरी की प्रतीक्षा';

  @override
  String get orgOpen => 'खुला';

  @override
  String get orgClosedChip => 'बंद';

  @override
  String get winTitle => 'अपॉइंटमेंट';

  @override
  String get winDrawn => 'लॉटरी हो गई';

  @override
  String get winOpen => 'रजिस्ट्रेशन खुला है';

  @override
  String get winClosed => 'रजिस्ट्रेशन बंद है';

  @override
  String winClosesAt(String time) {
    return 'रजिस्ट्रेशन बंद होगा: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'रजिस्ट्रेशन बंद हुआ: $time';
  }

  @override
  String get winCommitLabel =>
      'गुप्त संख्या का फ़िंगरप्रिंट, रजिस्ट्रेशन से पहले प्रकाशित';

  @override
  String get winCloseAndAssign => 'रजिस्ट्रेशन बंद करें और स्लॉट बाँटें';

  @override
  String get winCloseAndDraw => 'रजिस्ट्रेशन बंद करें और लॉटरी चलाएँ';

  @override
  String get winDrawConfirmTitle => 'लॉटरी चलाएँ?';

  @override
  String get winDrawConfirmBody =>
      'रजिस्ट्रेशन तुरंत बंद हो जाएगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get winDrawDone => 'लॉटरी पूरी हुई';

  @override
  String get winCounterCheck => 'काउंटर पर जाँच';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'यह खाता या $idLabel पहले से रजिस्टर्ड है। एक व्यक्ति, एक रजिस्ट्रेशन।';
  }

  @override
  String get winIdentifier => 'पहचानकर्ता';

  @override
  String get winClosedNotRegistered =>
      'रजिस्ट्रेशन बंद है। आपने इस विंडो में रजिस्टर नहीं किया।';

  @override
  String get winRegisterOnce => 'एक बार रजिस्टर करें';

  @override
  String get winNoRush =>
      'जल्दी की ज़रूरत नहीं: पहले रजिस्टर करने वाला आख़िरी के बराबर है।';

  @override
  String get winFullName => 'पूरा नाम';

  @override
  String get winEnterName => 'अपना नाम डालें';

  @override
  String get winIdentHelper =>
      'संख्या के रूप में नहीं, एन्क्रिप्टेड फ़िंगरप्रिंट के रूप में सहेजा जाता है। काउंटर पर आपसे माँगा जाएगा।';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel डालें';
  }

  @override
  String get winRegister => 'रजिस्टर करें';

  @override
  String get winYouCancelled =>
      'आपने इस विंडो में अपना रजिस्ट्रेशन रद्द कर दिया।';

  @override
  String get winCancelConfirmTitle => 'रजिस्ट्रेशन रद्द करें?';

  @override
  String get winCancelLoseSlot =>
      'आपका स्लॉट कतार में अगले व्यक्ति को चला जाएगा और वापस नहीं मिलेगा।';

  @override
  String get winCancelNoDraw => 'आप लॉटरी में शामिल नहीं होंगे।';

  @override
  String get winCancelled => 'रद्द';

  @override
  String get winCancelMine => 'मेरा रजिस्ट्रेशन रद्द करें';

  @override
  String get winYouAreRegistered => 'आप रजिस्टर्ड हैं';

  @override
  String winDrawAfter(String time) {
    return 'लॉटरी $time के बाद होगी। परिणाम देखने के लिए तब वापस आएँ।';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके पास $count मौके हैं क्योंकि आप पिछली विंडो में नहीं जीते।',
      one: 'आपके पास 1 मौका है',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'आप प्रतीक्षा सूची में हैं';

  @override
  String winWaitlistRank(int rank) {
    return 'आपका स्थान $rank है। अगर आपसे आगे कोई रद्द करता है, तो उसका स्लॉट अपने आप आपको मिल जाएगा।';
  }

  @override
  String get winYouGotSlot => 'आपका अपॉइंटमेंट है';

  @override
  String get winShowCode =>
      'यह कोड काउंटर पर दिखाएँ। इसे किसी और को ट्रांसफ़र नहीं किया जा सकता।';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'यह कोड अपने $idLabel के साथ काउंटर पर दिखाएँ। इसे किसी और को ट्रांसफ़र नहीं किया जा सकता।';
  }

  @override
  String get winStatAttempts => 'भेजे गए अनुरोध';

  @override
  String get winStatRegistered => 'रजिस्टर्ड';

  @override
  String get winStatRejected => 'अस्वीकृत डुप्लिकेट';

  @override
  String get winStatSlots => 'उपलब्ध स्लॉट';

  @override
  String get winBoardTitle => 'सार्वजनिक परिणाम';

  @override
  String get winBoardHint =>
      'किसी का अपॉइंटमेंट रद्द करने के लिए नाम को दबाकर रखें (जैसे अनुपस्थिति)।';

  @override
  String get winBoardEmpty => 'किसी ने रजिस्टर नहीं किया।';

  @override
  String get winStatusCancelled => 'रद्द';

  @override
  String get winStatusWaitlist => 'प्रतीक्षा सूची';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मौके',
      one: '1 मौका',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'आप';

  @override
  String winCancelEntryTitle(String name) {
    return '$name का अपॉइंटमेंट रद्द करें?';
  }

  @override
  String get winCancelEntryBody => 'यह कतार में अगले व्यक्ति को चला जाएगा।';

  @override
  String get winVerifyBadCommit =>
      'गुप्त संख्या रजिस्ट्रेशन से पहले प्रकाशित फ़िंगरप्रिंट से मेल नहीं खाती।';

  @override
  String get winVerifyOk =>
      'गुप्त संख्या फ़िंगरप्रिंट से मेल खाती है, और आपके फ़ोन पर निकाला गया क्रम प्रकाशित क्रम से बिल्कुल मेल खाता है।';

  @override
  String get winVerifyBadOrder =>
      'गुप्त संख्या सही है, पर प्रकाशित क्रम गणना से मेल नहीं खाता!';

  @override
  String get winVerifyTitle => 'किसी पर भरोसा न करें: खुद जाँचें';

  @override
  String get winVerifyBody =>
      'यह लॉटरी के बाद खोली गई गुप्त संख्या है। आपका फ़ोन सर्वर से पूछे बिना इससे क्रम निकालता है।';

  @override
  String get winVerifyButton => 'मेरे फ़ोन पर फिर से गणना करें';

  @override
  String get counterTitle => 'काउंटर पर जाँच';

  @override
  String get counterCode => 'अपॉइंटमेंट कोड';

  @override
  String counterShownIdent(String idLabel) {
    return 'दिखाया गया $idLabel';
  }

  @override
  String get counterCheck => 'जाँचें';

  @override
  String get counterValid => 'मान्य अपॉइंटमेंट';

  @override
  String get counterNoMatch =>
      'मेल नहीं: कोड गलत है, रद्द है, या इस व्यक्ति का नहीं है।';

  @override
  String get adminNewOrg => 'नया संगठन';

  @override
  String get adminNewOrgIntro =>
      'यह ऐप अपॉइंटमेंट देने वाले हर संगठन के लिए है। यह सबसे ज़्यादा तब मदद करता है जब आपके स्लॉट की माँग आपकी क्षमता से ज़्यादा हो: लॉटरी होड़, बॉट बुकिंग और स्लॉट की दोबारा बिक्री खत्म कर देती है।';

  @override
  String get adminOrgDetails => 'संगठन का विवरण';

  @override
  String get adminOrgName => 'संगठन का नाम';

  @override
  String get adminOrgNameHint => 'डॉ. सामी का क्लिनिक';

  @override
  String get adminEnterName => 'नाम डालें';

  @override
  String get adminShareCode => 'शेयर कोड';

  @override
  String get adminShareCodeHelper => 'ग्राहक यह कोड टाइप करते हैं';

  @override
  String get adminSlugInvalid => 'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न (3–30)';

  @override
  String get adminShortDescOptional => 'संक्षिप्त विवरण (वैकल्पिक)';

  @override
  String get adminCreate => 'बनाएँ';

  @override
  String get adminShareTitle => 'अपना संगठन ग्राहकों के साथ शेयर करें';

  @override
  String get adminShareHint =>
      'ग्राहक यह कोड \"संगठन खोजें\" में टाइप करते हैं।';

  @override
  String get adminServices => 'सेवाएँ';

  @override
  String get adminNoServices => 'अभी कोई सेवा नहीं';

  @override
  String get adminEdit => 'संपादित करें';

  @override
  String get adminOpenWindowTooltip => 'रजिस्ट्रेशन विंडो खोलें';

  @override
  String get adminAddService => 'सेवा जोड़ें';

  @override
  String get adminTeam => 'टीम';

  @override
  String get adminTeamHelp =>
      'स्टाफ़ काउंटर पर अपॉइंटमेंट जाँचता है और अनुपस्थित लोगों के अपॉइंटमेंट रद्द करता है। एडमिन सब कुछ प्रबंधित करते हैं। जोड़े जाने से पहले व्यक्ति को एक बार ऐप में साइन इन करना होगा।';

  @override
  String get adminEmail => 'ईमेल';

  @override
  String get adminRoleStaff => 'स्टाफ़';

  @override
  String get adminRoleAdmin => 'एडमिन';

  @override
  String get adminRoleCustomer => 'ग्राहक';

  @override
  String get adminAdded => 'जोड़ा गया';

  @override
  String get adminAdd => 'जोड़ें';

  @override
  String get adminNewService => 'नई सेवा';

  @override
  String get adminEditService => 'सेवा संपादित करें';

  @override
  String get adminServiceDetails => 'सेवा का विवरण';

  @override
  String get adminServiceName => 'सेवा का नाम';

  @override
  String get adminServiceNameHint => 'पहली विज़िट';

  @override
  String get adminBranchOptional => 'शाखा या स्थान (वैकल्पिक)';

  @override
  String get adminDescOptional => 'विवरण (वैकल्पिक)';

  @override
  String get adminAllocationMode => 'स्लॉट कैसे बाँटे जाएँ';

  @override
  String get adminPreventDuplicates => 'दोहरा रजिस्ट्रेशन रोकें';

  @override
  String get adminPreventDuplicatesHelp =>
      'हमेशा: हर खाते का एक रजिस्ट्रेशन। आप एक नंबर भी अनिवार्य कर सकते हैं जो काउंटर पर जाँचा जाए, ताकि एक व्यक्ति कई खातों से रजिस्टर न कर सके।';

  @override
  String get adminRequireId => 'ग्राहक से पहचान संख्या माँगें';

  @override
  String get adminFieldName => 'फ़ील्ड का नाम';

  @override
  String get adminFieldNameHint => 'आईडी नंबर, फ़ाइल नंबर, छात्र नंबर…';

  @override
  String get adminEnterFieldName => 'फ़ील्ड का नाम डालें';

  @override
  String get adminSave => 'सहेजें';

  @override
  String get adminSaved => 'सहेजा गया';

  @override
  String adminWindowTitle(String name) {
    return 'विंडो: $name';
  }

  @override
  String get adminWhenCloses => 'रजिस्ट्रेशन कब बंद होगा?';

  @override
  String get adminFifoCloseHint =>
      'आप विंडो पेज से स्लॉट पहले भी बाँट सकते हैं।';

  @override
  String get adminLotteryCloseHint =>
      'फिर विंडो पेज पर \"लॉटरी चलाएँ\" दबाएँ। आप इसे पहले भी चला सकते हैं।';

  @override
  String get adminSlotsToHandOut => 'बाँटे जाने वाले स्लॉट';

  @override
  String adminFromDay(String date) {
    return '$date से';
  }

  @override
  String get adminDaysCount => 'दिनों की संख्या';

  @override
  String adminFromTime(String time) {
    return '$time से';
  }

  @override
  String adminToTime(String time) {
    return '$time तक';
  }

  @override
  String get adminSlotLength => 'स्लॉट की अवधि';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कुल: $count स्लॉट',
      one: 'कुल: 1 स्लॉट',
      zero: 'कोई स्लॉट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'पहला स्लॉट रजिस्ट्रेशन बंद होने के बाद होना चाहिए।';

  @override
  String adminMaxSlots(int max) {
    return 'प्रति विंडो अधिकतम $max स्लॉट।';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count और';
  }

  @override
  String get adminRegistrationOpened => 'रजिस्ट्रेशन खुल गया';

  @override
  String get adminOpenAndPublish =>
      'रजिस्ट्रेशन खोलें और रहस्य का फ़िंगरप्रिंट प्रकाशित करें';

  @override
  String get plansNameFree => 'मुफ़्त';

  @override
  String get plansNameFair => 'निष्पक्ष';

  @override
  String get plansNameSeniority => 'वरिष्ठता';

  @override
  String get plansTitle => 'प्लान और कीमतें';

  @override
  String get plansHero =>
      'प्लान का भुगतान संगठन करता है। ग्राहक हमेशा मुफ़्त में रजिस्टर करते हैं।';

  @override
  String plansCurrentIs(String plan) {
    return 'मौजूदा प्लान: $plan';
  }

  @override
  String get plansCurrent => 'मौजूदा प्लान';

  @override
  String get plansUpgrade => 'अपग्रेड करें';

  @override
  String get plansChoose => 'चुनें';

  @override
  String plansUpgraded(String plan) {
    return 'आपका संगठन अब $plan प्लान पर है';
  }

  @override
  String get plansFreePrice => 'मुफ़्त';

  @override
  String plansPerMonth(String price) {
    return '$price / माह';
  }

  @override
  String get plansSuitsFree =>
      'उन जगहों के लिए जहाँ माँग शायद ही स्लॉट से ज़्यादा होती है: पहले आओ, पहले पाओ।';

  @override
  String get plansSuitsFair =>
      'भीड़ वाली जगहों के लिए जहाँ लोग स्लॉट के लिए होड़ करते हैं: निष्पक्ष, जाँचने योग्य लॉटरी होड़ और बॉट्स दोनों को ख़त्म करती है।';

  @override
  String get plansSuitsSeniority =>
      'कम स्लॉट वाली जगहों के लिए जहाँ कुछ लोग बार-बार हारते हैं: सबसे लंबा इंतज़ार करने वालों को पक्की बारी मिलती है।';

  @override
  String get plansFeatFifo => 'पहले आओ, पहले पाओ';

  @override
  String get plansFeatOneEntry => 'हर ID पर एक प्रविष्टि';

  @override
  String get plansFeatSlotOwner =>
      'स्लॉट अपने मालिक से जुड़ा, काउंटर पर जाँचा जाता है';

  @override
  String get plansFeatReassign => 'रद्द स्लॉट अपने-आप दोबारा आवंटित';

  @override
  String get plansFeatLottery => 'लॉटरी: खुलने के सेकंड पर कोई होड़ नहीं';

  @override
  String get plansFeatWeighted =>
      'भारित लॉटरी (प्राथमिकता समूहों को ज़्यादा मौके)';

  @override
  String get plansFeatVerifiable => 'जाँचने योग्य ड्रॉ जिसे कोई भी जाँच सके';

  @override
  String get plansFeatNoSprint =>
      'रजिस्ट्रेशन खुलने के सेकंड पर कोई भागदौड़ नहीं';

  @override
  String get plansFeatBots => 'बॉट्स को भी सबकी तरह सिर्फ़ एक प्रविष्टि';

  @override
  String get plansFeatSeniority =>
      'प्रतीक्षा वरिष्ठता वाली लॉटरी: लगातार N बार हारने के बाद पक्का स्लॉट';

  @override
  String get plansFeatNoShow => 'न आने वाले 14 दिनों के लिए ब्लॉक';

  @override
  String get plansCompareTitle => 'निष्पक्ष तुलना';

  @override
  String get plansRowPrice => 'ग्राहकों के लिए मुफ़्त रजिस्ट्रेशन';

  @override
  String get plansRowOneEntry => 'हर व्यक्ति की एक प्रविष्टि';

  @override
  String get plansRowNoRace => 'पहले सेकंड की कोई होड़ नहीं';

  @override
  String get plansRowBots => 'बॉट्स को कोई बढ़त नहीं';

  @override
  String get plansRowVerifiable => 'नतीजा जाँचा जा सकता है';

  @override
  String get plansRowPriority => 'इंतज़ार करने वालों को इनाम';

  @override
  String get plansRowLosers => 'बार-बार हारने के बाद पक्का स्लॉट';

  @override
  String get plansRowNoShow => 'न आने पर दंड';

  @override
  String get plansCompareLegend =>
      '✓ शामिल · ◐ आंशिक (भारित लॉटरी ज़्यादा मौके देती है, गारंटी नहीं) · ✗ शामिल नहीं';

  @override
  String get plansNote =>
      'ग्राहक हमेशा मुफ़्त में रजिस्टर करते हैं। सदस्यताएँ Google Play के ज़रिए हर माह नवीनीकृत होती हैं और कभी भी रद्द की जा सकती हैं।';

  @override
  String get plansTestMode => 'टेस्ट मोड: कोई असली भुगतान नहीं';

  @override
  String get adminPlanTitle => 'प्लान';

  @override
  String get adminPlanHelp =>
      'आपका प्लान तय करता है कि आपकी सेवाएँ कौन-से आवंटन मोड इस्तेमाल कर सकती हैं।';

  @override
  String get adminPlansButton => 'प्लान और कीमतें';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan ज़रूरी';
  }

  @override
  String get adminSeniorTitle => 'प्रतीक्षा वरिष्ठता';

  @override
  String get adminSeniorAfter => 'पक्के स्लॉट से पहले हार';

  @override
  String get adminSeniorAfterHelp =>
      'जो लगातार इतने ड्रॉ हारा हो उसे पहले स्लॉट मिलता है (2–10)।';

  @override
  String get adminSeniorShare => 'पक्के स्लॉट का अधिकतम %';

  @override
  String get adminSeniorShareHelp => 'बाकी हमेशा की तरह लॉटरी से (10–100)।';

  @override
  String get adminSeniorDays => 'हार समाप्त होने तक दिन';

  @override
  String get adminSeniorDaysHelp => 'पुरानी हारें अब नहीं गिनी जातीं (7–365)।';

  @override
  String get adminSeniorNoShow =>
      'जो अपने स्लॉट पर नहीं आते वे 14 दिनों के लिए ब्लॉक होते हैं; स्टाफ़ काउंटर पर अनुपस्थिति दर्ज करता है।';

  @override
  String get adminSeniorNeedsId =>
      'वरिष्ठता के लिए ज़रूरी, ताकि हारें उसी व्यक्ति के साथ रहें।';

  @override
  String adminNumberRange(int min, int max) {
    return '$min से $max तक कोई पूर्ण संख्या दर्ज करें';
  }

  @override
  String get aboutPlansTitle => 'प्लान';

  @override
  String get aboutPlansBody =>
      'संगठन प्लान चुनते हैं; ग्राहक हमेशा मुफ़्त में रजिस्टर करते हैं।';

  @override
  String get aboutPlanFree => 'पहले आओ, पहले पाओ।';

  @override
  String get aboutPlanFair =>
      'प्रति माह: लॉटरी, भारित लॉटरी, जाँचने योग्य ड्रॉ, कोई होड़ नहीं, बॉट्स की एक प्रविष्टि।';

  @override
  String get aboutPlanSeniority =>
      'प्रति माह: निष्पक्ष प्लान का सब कुछ, साथ में बार-बार हारने के बाद पक्का स्लॉट और न आने वालों पर ब्लॉक।';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'प्रतीक्षा वरिष्ठता: जो लगातार $after ड्रॉ हारा हो उसे इस बार पक्का स्लॉट मिलता है। $share% तक स्लॉट सबसे लंबा इंतज़ार करने वालों को, बाकी लॉटरी से।';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आपने $n राउंड इंतज़ार किया है।',
      one: 'आपने $n राउंड इंतज़ार किया है।',
      zero: 'आप अभी तक कोई ड्रॉ नहीं हारे।',
    );
    return '$_temp0 लगातार $after बार हारने के बाद आपका स्लॉट पक्का है।';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$after में से $n';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'इस राउंड में आप पक्के स्लॉट के योग्य हैं ($share% तक स्लॉट सबसे लंबा इंतज़ार करने वालों को जाते हैं)।';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'वरिष्ठता · $n राउंड इंतज़ार',
      one: 'वरिष्ठता · $n राउंड इंतज़ार',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'वरिष्ठता चिह्नित पंक्तियाँ पहले आती हैं (सबसे ज़्यादा हार पहले), फिर बाकी सब लॉटरी स्कोर के अनुसार। जाँच इसे भी दोबारा गिनती है।';

  @override
  String get counterMarkNoShow => 'अनुपस्थित चिह्नित करें';

  @override
  String get counterNoShowTitle => 'अनुपस्थित चिह्नित करें?';

  @override
  String get counterNoShowBody =>
      'इसका इस्तेमाल तभी करें जब व्यक्ति नहीं आया हो। वरिष्ठता मोड में उसे इस सेवा से 14 दिनों के लिए ब्लॉक कर दिया जाएगा।';

  @override
  String get counterNoShowDone => 'अनुपस्थित चिह्नित किया गया';

  @override
  String get counterNoShowFailed =>
      'चिह्नित करने के लिए कोई मेल खाता अपॉइंटमेंट नहीं';
}
