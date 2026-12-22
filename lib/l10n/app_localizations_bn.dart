// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'ন্যায্য সারি';

  @override
  String get notConfigured =>
      'এই বিল্ডে সার্ভারের ঠিকানা নেই।\nSUPABASE_URL ও SUPABASE_ANON_KEY দিয়ে আবার বিল্ড করুন।';

  @override
  String get copy => 'কপি করুন';

  @override
  String get copied => 'কপি হয়েছে';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get language => 'ভাষা';

  @override
  String get systemLanguage => 'ডিভাইসের ভাষা';

  @override
  String get modeLottery => 'লটারি';

  @override
  String get modeWeighted => 'ভারযুক্ত লটারি';

  @override
  String get modeFifo => 'আগে এলে আগে পাবেন';

  @override
  String get modeLotteryHelp =>
      'সবাই একটি সময়ের মধ্যে নিবন্ধন করেন, তারপর এমন লটারি হয় যা যে কেউ যাচাই করতে পারেন। নিবন্ধনের সময় কোনো ব্যাপার নয়।';

  @override
  String get modeWeightedHelp =>
      'লটারির মতোই, তবে যাঁরা আগের উইন্ডোতে হেরেছেন তাঁরা বেশি সুযোগ পান (৫ গুণ পর্যন্ত)।';

  @override
  String get modeFifoHelp =>
      'যিনি আগে নিবন্ধন করবেন তিনি প্রথম স্লট পাবেন। সবার জন্য যথেষ্ট স্লট থাকলে উপযুক্ত।';

  @override
  String get errNotAllowed => 'এই কাজের অনুমতি আপনার নেই।';

  @override
  String get errWindowClosed => 'নিবন্ধন উইন্ডো বন্ধ।';

  @override
  String get errWindowOpen =>
      'এই সেবার একটি উইন্ডো আগে থেকেই খোলা। আগে সেটির লটারি চালান।';

  @override
  String get errUserNotFound =>
      'এই ইমেলের কোনো ব্যবহারকারী নেই। তাঁকে আগে একবার অ্যাপে সাইন ইন করতে হবে।';

  @override
  String get errInvalidInput => 'অবৈধ তথ্য। ঘরগুলো দেখে নিন।';

  @override
  String get errSignIn => 'আগে সাইন ইন করুন।';

  @override
  String get errSlugTaken =>
      'এই প্রতিষ্ঠান কোডটি নেওয়া হয়ে গেছে। অন্য একটি বেছে নিন।';

  @override
  String get errSlugFormat =>
      'কোড: ছোট হাতের ইংরেজি অক্ষর, সংখ্যা ও হাইফেন, ৩ থেকে ৩০ অক্ষর।';

  @override
  String get errLogin => 'ইমেল বা পাসওয়ার্ড ভুল।';

  @override
  String get errOffline => 'ইন্টারনেট সংযোগ নেই।';

  @override
  String errGeneric(String details) {
    return 'কিছু একটা ভুল হয়েছে: $details';
  }

  @override
  String get modeSeniority => 'অপেক্ষার জ্যেষ্ঠতাসহ লটারি';

  @override
  String get modeSeniorityHelp =>
      'লটারি, তবে যিনি পরপর কয়েকবার হেরেছেন তিনি পরের বার নিশ্চিত স্লট পান। কেউ চিরকাল অপেক্ষা করেন না।';

  @override
  String get errPlanRequired =>
      'এই বরাদ্দ পদ্ধতি আপনার প্রতিষ্ঠানের প্ল্যানে নেই। আগে প্ল্যান আপগ্রেড করুন।';

  @override
  String get errNoShowPenalty =>
      'আপনি আপনার শেষ অ্যাপয়েন্টমেন্টে আসেননি, তাই কয়েক দিন এই সেবার জন্য নিবন্ধন করতে পারবেন না।';

  @override
  String get errIdRequired =>
      'জ্যেষ্ঠতা মোডে একটি আইডি ফিল্ড (যেমন জাতীয় পরিচয়পত্র নম্বর) দরকার, যাতে প্রত্যেককে একবারই গোনা হয়।';

  @override
  String get errPlanLimit =>
      'আপনি আপনার প্ল্যানের সীমায় পৌঁছেছেন। আরও যোগ করতে প্ল্যান আপগ্রেড করুন।';

  @override
  String get plansNameBusiness => 'বিজনেস';

  @override
  String get plansSuitsBusiness =>
      'বড় কেন্দ্রগুলোর জন্য যারা প্রতি মাসে হাজার হাজার গ্রাহককে সেবা দেয়।';

  @override
  String plansMonthly(String n) {
    return 'মাসে $nটি নিবন্ধন পর্যন্ত';
  }

  @override
  String get plansMonthlyUnlimited => 'সীমাহীন নিবন্ধন';

  @override
  String get plansVolumeNote =>
      'দাম আপনার আকারের সাথে বাড়ে: গ্রাহক আপনার প্ল্যান ছাড়িয়ে গেলে আপনি পরের প্ল্যানে যান। কোনো গ্রাহককে কখনো ফেরানো হয় না।';

  @override
  String usageOf(String used, String limit) {
    return 'এই মাসে: $limitটির মধ্যে $usedটি নিবন্ধন';
  }

  @override
  String usageUnlimited(String used) {
    return 'এই মাসে: $usedটি নিবন্ধন';
  }

  @override
  String get usageNear =>
      'এই মাসে আপনি প্ল্যানের বেশিরভাগ ব্যবহার করেছেন। উইন্ডো খোলা চালিয়ে যেতে প্ল্যান আপগ্রেড করুন।';

  @override
  String usageGrace(String date) {
    return 'আপনি প্ল্যানের সীমা পেরিয়েছেন। গ্রাহকেরা এখনও নিবন্ধন করতে পারেন, আর আপনি $date পর্যন্ত নতুন উইন্ডো খুলতে পারবেন। এরপর প্ল্যান আপগ্রেড করুন।';
  }

  @override
  String get usageBlocked =>
      'আপনি প্ল্যানের সীমা পেরিয়েছেন। নতুন উইন্ডো খুলতে প্ল্যান আপগ্রেড করুন। খোলা উইন্ডো ও বুকিংয়ে কোনো প্রভাব পড়ে না।';

  @override
  String get errStoreUnavailable =>
      'এই ডিভাইসে Google Play নেই। Google Play ইনস্টল বা আপডেট করে আবার চেষ্টা করুন।';

  @override
  String get homeNavEntries => 'বুকিং';

  @override
  String get homeNavOrgs => 'প্রতিষ্ঠান';

  @override
  String get homeNavAbout => 'পরিচিতি';

  @override
  String get aboutDeleteAccount => 'আমার অ্যাকাউন্ট মুছুন';

  @override
  String get aboutDeleteTitle => 'অ্যাকাউন্ট মুছবেন?';

  @override
  String get aboutDeleteBody =>
      'আপনার অ্যাকাউন্ট ও নিবন্ধন স্থায়ীভাবে মুছে যাবে, সাথে যে প্রতিষ্ঠানের আপনি একমাত্র অ্যাডমিন সেটিও। এটি ফেরানো যাবে না।';

  @override
  String get authTagline =>
      'প্রতিযোগিতা ও দালাল ছাড়া অ্যাপয়েন্টমেন্ট, গ্রাহকদের সময় দেয় এমন যেকোনো প্রতিষ্ঠানের জন্য।';

  @override
  String get authConfirmSent =>
      'আপনার ইমেলে একটি নিশ্চিতকরণ লিংক পাঠিয়েছি। এই ফোনেই খুলুন, অ্যাপ আপনাকে সাইন ইন করিয়ে দেবে।';

  @override
  String get authEmail => 'ইমেল';

  @override
  String get authEmailInvalid => 'অবৈধ ইমেল';

  @override
  String get authPassword => 'পাসওয়ার্ড';

  @override
  String authPasswordShort(int count) {
    return 'কমপক্ষে $count অক্ষর';
  }

  @override
  String get authSignUp => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get authSignIn => 'সাইন ইন';

  @override
  String get authHaveAccount => 'অ্যাকাউন্ট আছে: সাইন ইন';

  @override
  String get authNoAccount => 'এখনো অ্যাকাউন্ট নেই: তৈরি করুন';

  @override
  String get homeTabExplore => 'খুঁজুন';

  @override
  String get homeTabEntries => 'আমার বুকিং';

  @override
  String get homeTabOrgs => 'আমার প্রতিষ্ঠান';

  @override
  String get homeTabAbout => 'পরিচিতি';

  @override
  String get homeExploreTitle => 'প্রতিষ্ঠান খুঁজুন';

  @override
  String get homeExploreHero =>
      'স্বাগতম! প্রতিষ্ঠানের কোড লিখুন, তার সেবাগুলো দেখুন ও নিবন্ধন করুন।';

  @override
  String get homeEnterCode => 'প্রতিষ্ঠানের কোড লিখুন';

  @override
  String get homeEnterCodeHelp =>
      'প্রতিষ্ঠান আপনাকে clinic-sami-এর মতো একটি কোড বা স্ক্যান করার জন্য QR কোড দেবে।';

  @override
  String get homeOpen => 'খুলুন';

  @override
  String get homeExploreNote =>
      'যেকোনো প্রতিষ্ঠানের জন্য সাধারণ অ্যাপ, সবচেয়ে কাজের যখন চাহিদা উপলব্ধ স্লটের চেয়ে বেশি। বিস্তারিত \"পরিচিতি\"-তে।';

  @override
  String get homeEntriesHero =>
      'যে সব অ্যাপয়েন্টমেন্টে আপনি নিবন্ধন করেছেন এবং তার ফলাফল।';

  @override
  String get homeEntriesEmpty =>
      'আপনি এখনো কোনো অ্যাপয়েন্টমেন্টে নিবন্ধন করেননি।';

  @override
  String get homeStatusCancelled => 'বাতিল';

  @override
  String homeStatusRegistered(String time) {
    return 'নিবন্ধিত · লটারি $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'আপনার অ্যাপয়েন্টমেন্ট: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'অপেক্ষা তালিকা · আপনার অবস্থান $rank';
  }

  @override
  String get homeOrgsHero =>
      'যে প্রতিষ্ঠানগুলো আপনি পরিচালনা করেন বা যেখানে কাজ করেন।';

  @override
  String get homeRoleAdmin => 'অ্যাডমিন';

  @override
  String get homeRoleStaff => 'কর্মী';

  @override
  String get homeOrgsEmpty =>
      'আপনি কোনো প্রতিষ্ঠান পরিচালনা করেন না। গ্রাহকদের অ্যাপয়েন্টমেন্ট দিলে নিজের প্রতিষ্ঠান তৈরি করুন।';

  @override
  String get homeCreateOrg => 'নতুন প্রতিষ্ঠান তৈরি করুন';

  @override
  String get aboutHero =>
      'ন্যায্য অ্যাপয়েন্টমেন্ট: কোনো প্রতিযোগিতা নেই, বট নেই, দালাল নেই।';

  @override
  String get aboutWhoTitle => 'এই অ্যাপ কাদের জন্য?';

  @override
  String get aboutWhoBody =>
      'গ্রাহকদের অ্যাপয়েন্টমেন্ট দেয় এমন যেকোনো প্রতিষ্ঠান: ক্লিনিক, বিশ্ববিদ্যালয়, প্রশিক্ষণ কেন্দ্র, দোকান, সেবা অফিস বা সরকারি দপ্তর।';

  @override
  String get aboutWhereTitle => 'কোথায় সবচেয়ে বেশি সাহায্য করে?';

  @override
  String get aboutWhereBody =>
      'যখন চাহিদা উপলব্ধ স্লটের চেয়ে বেশি, মানুষ প্রথম সেকেন্ডে প্রতিযোগিতা করে, বট স্লট দখল করে আর দালালরা সেগুলো আবার বিক্রি করে:';

  @override
  String get aboutWhereList =>
      '• যে ডাক্তারের বুকিং মাসের পর মাস ভরা\n• সীমিত আসনের কোর্সে নিবন্ধন\n• কোনো পণ্যের সীমিত বিক্রি\n• ভিড়ে ঠাসা সরকারি সেবা';

  @override
  String get aboutWhenNotTitle => 'কখন এটির দরকার নেই?';

  @override
  String get aboutWhenNotBody =>
      'আপনার স্লট সবার জন্য যথেষ্ট হলে যেকোনো সাধারণ বুকিং অ্যাপই চলবে। এখানেও \"আগে এলে আগে পাবেন\" বেছে নিতে পারেন, তখন এটি সাধারণ বুকিংয়ের মতো কাজ করবে।';

  @override
  String get aboutHowTitle => 'কীভাবে কাজ করে?';

  @override
  String get aboutHowBody =>
      '১. প্রতিষ্ঠান একটি নিবন্ধন উইন্ডো খোলে এবং নিবন্ধন শুরুর আগে একটি গোপন সংখ্যার ফিঙ্গারপ্রিন্ট প্রকাশ করে।\n২. সবাই উইন্ডোর মধ্যে যেকোনো সময় একবার নিবন্ধন করেন। তাড়াহুড়োয় লাভ নেই।\n৩. বন্ধ হওয়ার পর লটারি হয় ও গোপন সংখ্যা প্রকাশ করা হয়, তাই যে কেউ নিজের ফোনে হিসাবটি আবার করে একই ফলাফল পেতে পারেন।\n৪. অ্যাপয়েন্টমেন্ট তার মালিকের, হস্তান্তর করা যায় না। বাতিল হলে স্বয়ংক্রিয়ভাবে সারির পরের জনের কাছে যায়।';

  @override
  String get aboutFairTitle => 'আগে এলে আগে পাবেন কেন নয়? লটারি কি ন্যায্য?';

  @override
  String get aboutFairBody =>
      '• স্লট যখন আবেদনকারীর চেয়ে কম, \"আগে এলে\" পদ্ধতি বট, দ্রুত ইন্টারনেট আর সেই দালালদের পুরস্কৃত করে যারা প্রথম সেকেন্ডে সব স্লট নিয়ে আবার বিক্রি করে।\n• লটারিতে সময়সীমার আগে নিবন্ধনকারী প্রত্যেকের সুযোগ হুবহু সমান। আগে নিবন্ধনে লাভ নেই, পরে নিবন্ধনে ক্ষতি নেই; সময়সীমা প্রকাশ্য।\n• ভারযুক্ত মোডে যাঁরা আগে হেরেছেন তাঁরা বাড়তি সুযোগ পান, ৫ গুণ পর্যন্ত।\n• যে কেউ নিজেই লটারি যাচাই করতে পারেন।\n• সবার জন্য যথেষ্ট স্লট থাকলে প্রতিষ্ঠান \"আগে এলে আগে পাবেন\" বেছে নিতে পারে।';

  @override
  String get aboutSignOut => 'সাইন আউট';

  @override
  String get orgTitle => 'প্রতিষ্ঠান';

  @override
  String get orgNotFound => 'এই কোডের কোনো প্রতিষ্ঠান নেই।';

  @override
  String get orgYouAdmin => 'আপনি এই প্রতিষ্ঠান পরিচালনা করেন';

  @override
  String get orgYouStaff => 'আপনি এই প্রতিষ্ঠানে কাজ করেন';

  @override
  String get orgManage => 'প্রতিষ্ঠান ও সেবা পরিচালনা';

  @override
  String get orgNoServices => 'এখনো কোনো সেবা নেই।';

  @override
  String get orgNoWindow => 'এখন কোনো নিবন্ধন উইন্ডো নেই';

  @override
  String orgDrawn(String slots) {
    return 'লটারি সম্পন্ন · $slotsটি স্লট';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'নিবন্ধন খোলা $time পর্যন্ত · $slotsটি স্লট · $count জন নিবন্ধিত';
  }

  @override
  String get orgClosed => 'নিবন্ধন শেষ · লটারির অপেক্ষা';

  @override
  String get orgOpen => 'খোলা';

  @override
  String get orgClosedChip => 'বন্ধ';

  @override
  String get winTitle => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get winDrawn => 'লটারি সম্পন্ন';

  @override
  String get winOpen => 'নিবন্ধন খোলা';

  @override
  String get winClosed => 'নিবন্ধন বন্ধ';

  @override
  String winClosesAt(String time) {
    return 'নিবন্ধন বন্ধ হবে: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'নিবন্ধন বন্ধ হয়েছে: $time';
  }

  @override
  String get winCommitLabel =>
      'গোপন সংখ্যার ফিঙ্গারপ্রিন্ট, নিবন্ধনের আগে প্রকাশিত';

  @override
  String get winCloseAndAssign => 'নিবন্ধন বন্ধ করে স্লট বরাদ্দ করুন';

  @override
  String get winCloseAndDraw => 'নিবন্ধন বন্ধ করে লটারি চালান';

  @override
  String get winDrawConfirmTitle => 'লটারি চালাবেন?';

  @override
  String get winDrawConfirmBody =>
      'নিবন্ধন সঙ্গে সঙ্গে বন্ধ হবে। এটি ফেরানো যাবে না।';

  @override
  String get winDrawDone => 'লটারি সম্পন্ন';

  @override
  String get winCounterCheck => 'কাউন্টারে যাচাই';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'এই অ্যাকাউন্ট বা $idLabel আগেই নিবন্ধিত। প্রতি জনে একটি নিবন্ধন।';
  }

  @override
  String get winIdentifier => 'শনাক্তকারী';

  @override
  String get winClosedNotRegistered =>
      'নিবন্ধন বন্ধ। আপনি এই উইন্ডোতে নিবন্ধন করেননি।';

  @override
  String get winRegisterOnce => 'একবার নিবন্ধন করুন';

  @override
  String get winNoRush =>
      'তাড়াহুড়োর দরকার নেই: প্রথম নিবন্ধনকারী আর শেষজন সমান।';

  @override
  String get winFullName => 'পুরো নাম';

  @override
  String get winEnterName => 'আপনার নাম লিখুন';

  @override
  String get winIdentHelper =>
      'সংখ্যা হিসেবে নয়, এনক্রিপ্ট করা ফিঙ্গারপ্রিন্ট হিসেবে সংরক্ষিত হয়। কাউন্টারে এটি চাওয়া হবে।';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel লিখুন';
  }

  @override
  String get winRegister => 'নিবন্ধন করুন';

  @override
  String get winYouCancelled => 'আপনি এই উইন্ডোতে আপনার নিবন্ধন বাতিল করেছেন।';

  @override
  String get winCancelConfirmTitle => 'নিবন্ধন বাতিল করবেন?';

  @override
  String get winCancelLoseSlot =>
      'আপনার স্লট সারির পরের জনের কাছে যাবে এবং ফেরত পাওয়া যাবে না।';

  @override
  String get winCancelNoDraw => 'আপনি লটারিতে অংশ নেবেন না।';

  @override
  String get winCancelled => 'বাতিল';

  @override
  String get winCancelMine => 'আমার নিবন্ধন বাতিল করুন';

  @override
  String get winYouAreRegistered => 'আপনি নিবন্ধিত';

  @override
  String winDrawAfter(String time) {
    return 'লটারি হবে $time-এর পরে। ফলাফল দেখতে তখন ফিরে আসুন।';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আগের উইন্ডোতে জেতেননি বলে আপনার $countটি সুযোগ আছে।',
      one: 'আপনার ১টি সুযোগ আছে',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'আপনি অপেক্ষা তালিকায় আছেন';

  @override
  String winWaitlistRank(int rank) {
    return 'আপনার অবস্থান $rank। আপনার আগের কেউ বাতিল করলে তার স্লট স্বয়ংক্রিয়ভাবে আপনার কাছে আসবে।';
  }

  @override
  String get winYouGotSlot => 'আপনার অ্যাপয়েন্টমেন্ট আছে';

  @override
  String get winShowCode =>
      'কাউন্টারে এই কোডটি দেখান। এটি অন্য কাউকে হস্তান্তর করা যায় না।';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'কাউন্টারে আপনার $idLabel সহ এই কোডটি দেখান। এটি অন্য কাউকে হস্তান্তর করা যায় না।';
  }

  @override
  String get winStatAttempts => 'পাঠানো অনুরোধ';

  @override
  String get winStatRegistered => 'নিবন্ধিত';

  @override
  String get winStatRejected => 'বাতিল করা ডুপ্লিকেট';

  @override
  String get winStatSlots => 'উপলব্ধ স্লট';

  @override
  String get winBoardTitle => 'প্রকাশ্য ফলাফল';

  @override
  String get winBoardHint =>
      'কারও অ্যাপয়েন্টমেন্ট বাতিল করতে নামটি চেপে ধরে রাখুন (যেমন অনুপস্থিতি)।';

  @override
  String get winBoardEmpty => 'কেউ নিবন্ধন করেননি।';

  @override
  String get winStatusCancelled => 'বাতিল';

  @override
  String get winStatusWaitlist => 'অপেক্ষা তালিকা';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সুযোগ',
      one: '১টি সুযোগ',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'আপনি';

  @override
  String winCancelEntryTitle(String name) {
    return '$name-এর অ্যাপয়েন্টমেন্ট বাতিল করবেন?';
  }

  @override
  String get winCancelEntryBody => 'এটি সারির পরের জনের কাছে যাবে।';

  @override
  String get winVerifyBadCommit =>
      'গোপন সংখ্যাটি নিবন্ধনের আগে প্রকাশিত ফিঙ্গারপ্রিন্টের সঙ্গে মেলে না।';

  @override
  String get winVerifyOk =>
      'গোপন সংখ্যা ফিঙ্গারপ্রিন্টের সঙ্গে মেলে, এবং আপনার ফোনে হিসাব করা ক্রম প্রকাশিত ক্রমের সঙ্গে হুবহু মেলে।';

  @override
  String get winVerifyBadOrder =>
      'গোপন সংখ্যা সঠিক, কিন্তু প্রকাশিত ক্রম হিসাবের সঙ্গে মেলে না!';

  @override
  String get winVerifyTitle => 'কাউকে বিশ্বাস করবেন না: নিজেই যাচাই করুন';

  @override
  String get winVerifyBody =>
      'এটি লটারির পরে প্রকাশিত গোপন সংখ্যা। আপনার ফোন সার্ভারকে জিজ্ঞাসা না করেই এ থেকে ক্রম হিসাব করে।';

  @override
  String get winVerifyButton => 'আমার ফোনে আবার হিসাব করুন';

  @override
  String get counterTitle => 'কাউন্টারে যাচাই';

  @override
  String get counterCode => 'অ্যাপয়েন্টমেন্ট কোড';

  @override
  String counterShownIdent(String idLabel) {
    return 'দেখানো $idLabel';
  }

  @override
  String get counterCheck => 'যাচাই করুন';

  @override
  String get counterValid => 'বৈধ অ্যাপয়েন্টমেন্ট';

  @override
  String get counterNoMatch => 'মেলেনি: কোড ভুল, বাতিল, বা এই ব্যক্তির নয়।';

  @override
  String get adminNewOrg => 'নতুন প্রতিষ্ঠান';

  @override
  String get adminNewOrgIntro =>
      'অ্যাপয়েন্টমেন্ট দেয় এমন যেকোনো প্রতিষ্ঠানে অ্যাপটি কাজ করে। আপনার স্লটের চাহিদা আপনার সামর্থ্যের চেয়ে বেশি হলে এটি সবচেয়ে কাজে আসে: লটারি প্রতিযোগিতা, বট বুকিং ও স্লট পুনর্বিক্রি বন্ধ করে।';

  @override
  String get adminOrgDetails => 'প্রতিষ্ঠানের বিবরণ';

  @override
  String get adminOrgName => 'প্রতিষ্ঠানের নাম';

  @override
  String get adminOrgNameHint => 'ডা. সামির ক্লিনিক';

  @override
  String get adminEnterName => 'নাম লিখুন';

  @override
  String get adminShareCode => 'শেয়ার কোড';

  @override
  String get adminShareCodeHelper => 'গ্রাহকরা এই কোড টাইপ করেন';

  @override
  String get adminSlugInvalid =>
      'ছোট হাতের ইংরেজি অক্ষর, সংখ্যা ও হাইফেন (৩–৩০)';

  @override
  String get adminShortDescOptional => 'সংক্ষিপ্ত বিবরণ (ঐচ্ছিক)';

  @override
  String get adminCreate => 'তৈরি করুন';

  @override
  String get adminShareTitle => 'গ্রাহকদের সঙ্গে আপনার প্রতিষ্ঠান শেয়ার করুন';

  @override
  String get adminShareHint =>
      'গ্রাহকরা \"প্রতিষ্ঠান খুঁজুন\"-এ এই কোড টাইপ করেন।';

  @override
  String get adminServices => 'সেবা';

  @override
  String get adminNoServices => 'এখনো কোনো সেবা নেই';

  @override
  String get adminEdit => 'সম্পাদনা';

  @override
  String get adminOpenWindowTooltip => 'নিবন্ধন উইন্ডো খুলুন';

  @override
  String get adminAddService => 'সেবা যোগ করুন';

  @override
  String get adminTeam => 'দল';

  @override
  String get adminTeamHelp =>
      'কর্মীরা কাউন্টারে অ্যাপয়েন্টমেন্ট যাচাই করেন ও অনুপস্থিতদের বাতিল করেন। অ্যাডমিনরা সবকিছু পরিচালনা করেন। যোগ করার আগে ব্যক্তিকে একবার অ্যাপে সাইন ইন করতে হবে।';

  @override
  String get adminEmail => 'ইমেল';

  @override
  String get adminRoleStaff => 'কর্মী';

  @override
  String get adminRoleAdmin => 'অ্যাডমিন';

  @override
  String get adminRoleCustomer => 'গ্রাহক';

  @override
  String get adminAdded => 'যোগ হয়েছে';

  @override
  String get adminAdd => 'যোগ করুন';

  @override
  String get adminNewService => 'নতুন সেবা';

  @override
  String get adminEditService => 'সেবা সম্পাদনা';

  @override
  String get adminServiceDetails => 'সেবার বিবরণ';

  @override
  String get adminServiceName => 'সেবার নাম';

  @override
  String get adminServiceNameHint => 'প্রথম সাক্ষাৎ';

  @override
  String get adminBranchOptional => 'শাখা বা অবস্থান (ঐচ্ছিক)';

  @override
  String get adminDescOptional => 'বিবরণ (ঐচ্ছিক)';

  @override
  String get adminAllocationMode => 'স্লট কীভাবে বরাদ্দ হবে';

  @override
  String get adminPreventDuplicates => 'দ্বৈত নিবন্ধন আটকান';

  @override
  String get adminPreventDuplicatesHelp =>
      'সবসময়: প্রতি অ্যাকাউন্টে একটি নিবন্ধন। কাউন্টারে যাচাই করা হয় এমন একটি নম্বরও চাইতে পারেন, যাতে একজন একাধিক অ্যাকাউন্ট দিয়ে নিবন্ধন করতে না পারেন।';

  @override
  String get adminRequireId => 'গ্রাহকের কাছে পরিচয় নম্বর চান';

  @override
  String get adminFieldName => 'ঘরের নাম';

  @override
  String get adminFieldNameHint =>
      'এনআইডি নম্বর, ফাইল নম্বর, শিক্ষার্থী নম্বর…';

  @override
  String get adminEnterFieldName => 'ঘরের নাম লিখুন';

  @override
  String get adminSave => 'সংরক্ষণ';

  @override
  String get adminSaved => 'সংরক্ষিত';

  @override
  String adminWindowTitle(String name) {
    return 'উইন্ডো: $name';
  }

  @override
  String get adminWhenCloses => 'নিবন্ধন কখন বন্ধ হবে?';

  @override
  String get adminFifoCloseHint =>
      'উইন্ডো পেজ থেকে আগেও স্লট বিতরণ করতে পারেন।';

  @override
  String get adminLotteryCloseHint =>
      'তারপর উইন্ডো পেজে \"লটারি চালান\" চাপুন। আগেও চালাতে পারেন।';

  @override
  String get adminSlotsToHandOut => 'বিতরণযোগ্য স্লট';

  @override
  String adminFromDay(String date) {
    return '$date থেকে';
  }

  @override
  String get adminDaysCount => 'দিনের সংখ্যা';

  @override
  String adminFromTime(String time) {
    return '$time থেকে';
  }

  @override
  String adminToTime(String time) {
    return '$time পর্যন্ত';
  }

  @override
  String get adminSlotLength => 'স্লটের দৈর্ঘ্য';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '১ মিনিট',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মোট: $countটি স্লট',
      one: 'মোট: ১টি স্লট',
      zero: 'কোনো স্লট নেই',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'প্রথম স্লট নিবন্ধন বন্ধ হওয়ার পরে হতে হবে।';

  @override
  String adminMaxSlots(int max) {
    return 'প্রতি উইন্ডোতে সর্বোচ্চ $maxটি স্লট।';
  }

  @override
  String adminMoreSlots(int count) {
    return '+আরও $countটি';
  }

  @override
  String get adminRegistrationOpened => 'নিবন্ধন খোলা হয়েছে';

  @override
  String get adminOpenAndPublish =>
      'নিবন্ধন খুলুন ও গোপন সংখ্যার ফিঙ্গারপ্রিন্ট প্রকাশ করুন';

  @override
  String get plansNameFree => 'ফ্রি';

  @override
  String get plansNameFair => 'ন্যায্য';

  @override
  String get plansNameSeniority => 'জ্যেষ্ঠতা';

  @override
  String get plansTitle => 'প্ল্যান ও মূল্য';

  @override
  String get plansHero =>
      'প্ল্যানের মূল্য প্রতিষ্ঠান দেয়। গ্রাহকেরা সবসময় বিনামূল্যে নিবন্ধন করেন।';

  @override
  String plansCurrentIs(String plan) {
    return 'বর্তমান প্ল্যান: $plan';
  }

  @override
  String get plansCurrent => 'বর্তমান প্ল্যান';

  @override
  String get plansUpgrade => 'আপগ্রেড';

  @override
  String get plansChoose => 'বেছে নিন';

  @override
  String plansUpgraded(String plan) {
    return 'আপনার প্রতিষ্ঠান এখন $plan প্ল্যানে আছে';
  }

  @override
  String get plansFreePrice => 'বিনামূল্যে';

  @override
  String plansPerMonth(String price) {
    return '$price / মাস';
  }

  @override
  String get plansSuitsFree =>
      'যেখানে চাহিদা খুব কমই স্লটের চেয়ে বেশি হয়: আগে এলে আগে পাবেন।';

  @override
  String get plansSuitsFair =>
      'ভিড়ের জায়গার জন্য যেখানে মানুষ স্লটের জন্য প্রতিযোগিতা করে: ন্যায্য, যাচাইযোগ্য লটারি প্রতিযোগিতা ও বট দুটোই বন্ধ করে।';

  @override
  String get plansSuitsSeniority =>
      'দুর্লভ স্লটের জন্য যেখানে কেউ কেউ বারবার হারেন: যাঁরা সবচেয়ে বেশি অপেক্ষা করেছেন তাঁরা নিশ্চিত পালা পান।';

  @override
  String get plansFeatFifo => 'আগে এলে আগে পাবেন';

  @override
  String get plansFeatOneEntry => 'প্রতি আইডিতে একটি এন্ট্রি';

  @override
  String get plansFeatSlotOwner =>
      'স্লট তার মালিকের সাথে যুক্ত, কাউন্টারে যাচাই করা হয়';

  @override
  String get plansFeatReassign => 'বাতিল স্লট স্বয়ংক্রিয়ভাবে পুনর্বরাদ্দ';

  @override
  String get plansFeatLottery => 'লটারি: খোলার সেকেন্ডে কোনো প্রতিযোগিতা নেই';

  @override
  String get plansFeatWeighted =>
      'ভারযুক্ত লটারি (অগ্রাধিকার গোষ্ঠী বেশি সুযোগ পায়)';

  @override
  String get plansFeatVerifiable =>
      'যাচাইযোগ্য ড্র যা যে কেউ পরীক্ষা করতে পারেন';

  @override
  String get plansFeatNoSprint => 'নিবন্ধন খোলার সেকেন্ডে কোনো দৌড়ঝাঁপ নেই';

  @override
  String get plansFeatBots => 'বটরাও সবার মতো একটিই এন্ট্রি পায়';

  @override
  String get plansFeatSeniority =>
      'অপেক্ষার জ্যেষ্ঠতাসহ লটারি: পরপর N বার হারার পর নিশ্চিত স্লট';

  @override
  String get plansFeatNoShow => 'অনুপস্থিতরা ১৪ দিনের জন্য ব্লক';

  @override
  String get plansCompareTitle => 'ন্যায্য তুলনা';

  @override
  String get plansRowPrice => 'গ্রাহকদের জন্য বিনামূল্যে নিবন্ধন';

  @override
  String get plansRowOneEntry => 'প্রতি ব্যক্তি একটি এন্ট্রি';

  @override
  String get plansRowNoRace => 'প্রথম সেকেন্ডের প্রতিযোগিতা নেই';

  @override
  String get plansRowBots => 'বটদের কোনো সুবিধা নেই';

  @override
  String get plansRowVerifiable => 'ফলাফল যাচাই করা যায়';

  @override
  String get plansRowPriority => 'যাঁরা অপেক্ষা করেছেন তাঁদের পুরস্কৃত করে';

  @override
  String get plansRowLosers => 'বারবার হারার পর নিশ্চিত স্লট';

  @override
  String get plansRowNoShow => 'অনুপস্থিতির শাস্তি';

  @override
  String get plansCompareLegend =>
      '✓ অন্তর্ভুক্ত · ◐ আংশিক (ভারযুক্ত লটারি বেশি সুযোগ দেয়, নিশ্চয়তা নয়) · ✗ অন্তর্ভুক্ত নয়';

  @override
  String get plansNote =>
      'গ্রাহকেরা সবসময় বিনামূল্যে নিবন্ধন করেন। সাবস্ক্রিপশন Google Play-এর মাধ্যমে প্রতি মাসে নবায়ন হয় এবং যেকোনো সময় বাতিল করা যায়।';

  @override
  String get plansTestMode => 'টেস্ট মোড: কোনো আসল পেমেন্ট নেই';

  @override
  String get adminPlanTitle => 'প্ল্যান';

  @override
  String get adminPlanHelp =>
      'আপনার প্ল্যান ঠিক করে আপনার সেবাগুলো কোন বরাদ্দ পদ্ধতি ব্যবহার করতে পারবে।';

  @override
  String get adminPlansButton => 'প্ল্যান ও মূল্য';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan প্রয়োজন';
  }

  @override
  String get adminSeniorTitle => 'অপেক্ষার জ্যেষ্ঠতা';

  @override
  String get adminSeniorAfter => 'নিশ্চিত স্লটের আগে হারের সংখ্যা';

  @override
  String get adminSeniorAfterHelp =>
      'যিনি পরপর এতগুলো ড্র হেরেছেন তিনি আগে স্লট পান (২–১০)।';

  @override
  String get adminSeniorShare => 'নিশ্চিত স্লটের সর্বোচ্চ %';

  @override
  String get adminSeniorShareHelp => 'বাকিগুলো যথারীতি লটারিতে (১০–১০০)।';

  @override
  String get adminSeniorDays => 'হার মেয়াদোত্তীর্ণ হওয়ার দিন';

  @override
  String get adminSeniorDaysHelp => 'পুরোনো হার আর গোনা হয় না (৭–৩৬৫)।';

  @override
  String get adminSeniorNoShow =>
      'যাঁরা নিজের স্লটে আসেন না তাঁরা ১৪ দিনের জন্য ব্লক হন; কর্মীরা কাউন্টারে অনুপস্থিতি চিহ্নিত করেন।';

  @override
  String get adminSeniorNeedsId =>
      'জ্যেষ্ঠতার জন্য আবশ্যক, যাতে হার একই ব্যক্তির সাথে থাকে।';

  @override
  String adminNumberRange(int min, int max) {
    return '$min থেকে $max পর্যন্ত একটি পূর্ণসংখ্যা লিখুন';
  }

  @override
  String get aboutPlansTitle => 'প্ল্যান';

  @override
  String get aboutPlansBody =>
      'প্রতিষ্ঠান প্ল্যান বেছে নেয়; গ্রাহকেরা সবসময় বিনামূল্যে নিবন্ধন করেন।';

  @override
  String get aboutPlanFree => 'আগে এলে আগে পাবেন।';

  @override
  String get aboutPlanFair =>
      'প্রতি মাসে: লটারি, ভারযুক্ত লটারি, যাচাইযোগ্য ড্র, কোনো প্রতিযোগিতা নেই, বট পায় একটি এন্ট্রি।';

  @override
  String get aboutPlanSeniority =>
      'প্রতি মাসে: ন্যায্য প্ল্যানের সবকিছু, সাথে বারবার হারার পর নিশ্চিত স্লট এবং অনুপস্থিতদের ব্লক।';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'অপেক্ষার জ্যেষ্ঠতা: যিনি পরপর $afterটি ড্র হেরেছেন তিনি এবার নিশ্চিত স্লট পাবেন। $share% পর্যন্ত স্লট সবচেয়ে বেশি অপেক্ষাকারীদের, বাকিগুলো লটারিতে।';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আপনি $n রাউন্ড অপেক্ষা করেছেন।',
      one: 'আপনি $n রাউন্ড অপেক্ষা করেছেন।',
      zero: 'আপনি এখনো কোনো ড্র হারেননি।',
    );
    return '$_temp0 পরপর $afterবার হারার পর আপনার স্লট নিশ্চিত।';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$after-এর মধ্যে $n';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'এই রাউন্ডে আপনি নিশ্চিত স্লটের যোগ্য ($share% পর্যন্ত স্লট সবচেয়ে বেশি অপেক্ষাকারীদের যায়)।';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'জ্যেষ্ঠতা · $n রাউন্ড অপেক্ষা',
      one: 'জ্যেষ্ঠতা · $n রাউন্ড অপেক্ষা',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'জ্যেষ্ঠতা চিহ্নিত সারিগুলো আগে থাকে (সবচেয়ে বেশি হার আগে), তারপর বাকি সবাই লটারি স্কোর অনুযায়ী। যাচাই এটিও আবার হিসাব করে।';

  @override
  String get counterMarkNoShow => 'অনুপস্থিত চিহ্নিত করুন';

  @override
  String get counterNoShowTitle => 'অনুপস্থিত চিহ্নিত করবেন?';

  @override
  String get counterNoShowBody =>
      'শুধু তখনই ব্যবহার করুন যখন ব্যক্তি আসেননি। জ্যেষ্ঠতা মোডে তাঁকে ১৪ দিনের জন্য এই সেবা থেকে ব্লক করা হবে।';

  @override
  String get counterNoShowDone => 'অনুপস্থিত চিহ্নিত হয়েছে';

  @override
  String get counterNoShowFailed =>
      'চিহ্নিত করার মতো কোনো মিলে যাওয়া অ্যাপয়েন্টমেন্ট নেই';
}
