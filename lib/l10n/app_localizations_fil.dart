// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appName => 'Patas na Pila';

  @override
  String get notConfigured =>
      'Walang server address ang build na ito.\nI-rebuild gamit ang SUPABASE_URL at SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Kopyahin';

  @override
  String get copied => 'Nakopya';

  @override
  String get retry => 'Subukang muli';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get confirm => 'Kumpirmahin';

  @override
  String get language => 'Wika';

  @override
  String get systemLanguage => 'Wika ng device';

  @override
  String get modeLottery => 'Bunutan';

  @override
  String get modeWeighted => 'May-timbang na bunutan';

  @override
  String get modeFifo => 'Kung sino ang nauna';

  @override
  String get modeLotteryHelp =>
      'Lahat ay magpaparehistro sa loob ng isang panahon, saka gagawin ang bunutang kayang i-verify ng sinuman. Hindi mahalaga ang oras ng pagpaparehistro.';

  @override
  String get modeWeightedHelp =>
      'Gaya ng bunutan, pero mas malaki ang tsansa ng mga natalo sa mga naunang window (hanggang 5 beses).';

  @override
  String get modeFifoHelp =>
      'Kung sino ang unang magparehistro, siya ang makakakuha ng unang slot. Angkop kapag sapat ang slot para sa lahat.';

  @override
  String get errNotAllowed => 'Wala kang pahintulot para sa aksyong ito.';

  @override
  String get errWindowClosed => 'Sarado na ang registration window.';

  @override
  String get errWindowOpen =>
      'May bukas nang window ang serbisyong ito. Gawin muna ang bunutan nito.';

  @override
  String get errUserNotFound =>
      'Walang user na may ganitong email. Kailangan muna niyang mag-sign in sa app nang isang beses.';

  @override
  String get errInvalidInput => 'Hindi wastong data. Suriin ang mga field.';

  @override
  String get errSignIn => 'Mag-sign in muna.';

  @override
  String get errSlugTaken =>
      'May gumagamit na ng code ng organisasyong ito. Pumili ng iba.';

  @override
  String get errSlugFormat =>
      'Code: maliliit na letrang Ingles, numero at gitling, 3 hanggang 30 character.';

  @override
  String get errLogin => 'Maling email o password.';

  @override
  String get errOffline => 'Walang koneksyon sa internet.';

  @override
  String errGeneric(String details) {
    return 'May nangyaring mali: $details';
  }

  @override
  String get modeSeniority => 'Bunutan na may seniority sa paghihintay';

  @override
  String get modeSeniorityHelp =>
      'Isang bunutan, pero ang natalo nang ilang beses nang sunod-sunod ay may garantisadong slot sa susunod. Walang naghihintay habambuhay.';

  @override
  String get errPlanRequired =>
      'Wala sa plan ng organisasyon mo ang allocation mode na ito. I-upgrade muna ang plan.';

  @override
  String get errNoShowPenalty =>
      'Hindi ka sumipot sa huling appointment mo, kaya hindi ka makakapagparehistro sa serbisyong ito nang ilang araw.';

  @override
  String get errIdRequired =>
      'Kailangan ng seniority mode ng ID field (hal. national ID) para isang beses lang mabilang ang bawat tao.';

  @override
  String get errPlanLimit =>
      'Naabot mo na ang limitasyon ng iyong plano. I-upgrade ang plano para magdagdag pa.';

  @override
  String get plansNameBusiness => 'Negosyo';

  @override
  String get plansSuitsBusiness =>
      'Para sa malalaking sentro na naglilingkod sa libu-libong customer bawat buwan.';

  @override
  String plansMonthly(String n) {
    return 'Hanggang $n rehistro bawat buwan';
  }

  @override
  String get plansMonthlyUnlimited => 'Walang limitasyong rehistro';

  @override
  String get plansVolumeNote =>
      'Sumusunod ang presyo sa laki mo: kapag lumampas ang mga customer sa plano mo, lilipat ka sa susunod. Walang customer na tinatanggihan.';

  @override
  String usageOf(String used, String limit) {
    return 'Ngayong buwan: $used sa $limit rehistro';
  }

  @override
  String usageUnlimited(String used) {
    return 'Ngayong buwan: $used rehistro';
  }

  @override
  String get usageNear =>
      'Nagamit mo na ang halos buong plano ngayong buwan. Mag-upgrade para patuloy na makapagbukas ng window.';

  @override
  String usageGrace(String date) {
    return 'Lumampas ka na sa limitasyon ng plano. Makakapagrehistro pa rin ang mga customer, at makakapagbukas ka ng bagong window hanggang $date. Pagkatapos, mag-upgrade.';
  }

  @override
  String get usageBlocked =>
      'Lumampas ka na sa limitasyon ng plano. Mag-upgrade para makapagbukas ng bagong window. Hindi apektado ang mga bukas na window at booking.';

  @override
  String get errStoreUnavailable =>
      'Hindi available ang Google Play sa device na ito. I-install o i-update ang Google Play, saka subukan ulit.';

  @override
  String get homeNavEntries => 'Booking';

  @override
  String get homeNavOrgs => 'Mga org';

  @override
  String get homeNavAbout => 'Tungkol';

  @override
  String get aboutDeleteAccount => 'Burahin ang account ko';

  @override
  String get aboutDeleteTitle => 'Burahin ang account mo?';

  @override
  String get aboutDeleteBody =>
      'Permanenteng mabubura ang account at mga rehistro mo, pati ang bawat organisasyong ikaw lang ang admin. Hindi na ito maibabalik.';

  @override
  String get authTagline =>
      'Mga appointment nang walang unahan at walang broker, para sa anumang organisasyong nagbu-book ng customer.';

  @override
  String get authConfirmSent =>
      'Nagpadala kami ng confirmation link sa email mo. Buksan ito sa teleponong ito at isa-sign in ka ng app.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Hindi wastong email';

  @override
  String get authPassword => 'Password';

  @override
  String authPasswordShort(int count) {
    return 'Hindi bababa sa $count character';
  }

  @override
  String get authSignUp => 'Gumawa ng account';

  @override
  String get authSignIn => 'Mag-sign in';

  @override
  String get authHaveAccount => 'May account ako: mag-sign in';

  @override
  String get authNoAccount => 'Wala pang account: gumawa';

  @override
  String get homeTabExplore => 'Hanapin';

  @override
  String get homeTabEntries => 'Mga booking ko';

  @override
  String get homeTabOrgs => 'Mga org ko';

  @override
  String get homeTabAbout => 'Tungkol';

  @override
  String get homeExploreTitle => 'Maghanap ng organisasyon';

  @override
  String get homeExploreHero =>
      'Kumusta! Ilagay ang code ng organisasyon para makita ang mga serbisyo nito at magparehistro.';

  @override
  String get homeEnterCode => 'Ilagay ang code ng organisasyon';

  @override
  String get homeEnterCodeHelp =>
      'Bibigyan ka ng organisasyon ng code gaya ng clinic-sami, o QR code na ii-scan.';

  @override
  String get homeOpen => 'Buksan';

  @override
  String get homeExploreNote =>
      'Pangkalahatang app para sa anumang organisasyon, pinakakapaki-pakinabang kapag mas marami ang demand kaysa sa slot. Detalye sa \"Tungkol\".';

  @override
  String get homeEntriesHero =>
      'Lahat ng appointment na pinagparehistruhan mo at ang resulta nito.';

  @override
  String get homeEntriesEmpty =>
      'Hindi ka pa nagpaparehistro sa anumang appointment.';

  @override
  String get homeStatusCancelled => 'Kinansela';

  @override
  String homeStatusRegistered(String time) {
    return 'Nakarehistro · bunutan $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Ang appointment mo: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Waiting list · puwesto mo $rank';
  }

  @override
  String get homeOrgsHero =>
      'Mga organisasyong pinamamahalaan mo o pinagtatrabahuhan.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Staff';

  @override
  String get homeOrgsEmpty =>
      'Wala kang pinamamahalaang organisasyon. Kung nagbu-book ka ng appointment para sa customer, gumawa ng sarili mo.';

  @override
  String get homeCreateOrg => 'Gumawa ng bagong organisasyon';

  @override
  String get aboutHero =>
      'Patas na appointment: walang unahan, walang bot, walang broker.';

  @override
  String get aboutWhoTitle => 'Para kanino ang app na ito?';

  @override
  String get aboutWhoBody =>
      'Sa anumang organisasyong nagbu-book ng appointment para sa customer: klinika, unibersidad, training center, tindahan, service office o ahensya ng gobyerno.';

  @override
  String get aboutWhereTitle => 'Saan ito pinakanakakatulong?';

  @override
  String get aboutWhereBody =>
      'Kapag mas marami ang demand kaysa sa slot, nag-uunahan ang mga tao sa unang segundo, inaagaw ng mga bot ang slot at ibinebenta ito muli ng mga broker:';

  @override
  String get aboutWhereList =>
      '• Doktor na fully booked nang ilang buwan\n• Course registration na limitado ang upuan\n• Limitadong paglabas ng produkto\n• Siksikang serbisyo publiko';

  @override
  String get aboutWhenNotTitle => 'Kailan hindi mo ito kailangan?';

  @override
  String get aboutWhenNotBody =>
      'Kung sapat ang slot para sa lahat, puwede na ang anumang karaniwang booking app. Puwede ka ring pumili ng \"kung sino ang nauna\" dito at gagana ito gaya ng karaniwang booking.';

  @override
  String get aboutHowTitle => 'Paano ito gumagana?';

  @override
  String get aboutHowBody =>
      '1. Magbubukas ang organisasyon ng registration window at maglalathala ng fingerprint ng isang lihim na numero bago magsimula ang pagpaparehistro.\n2. Magpaparehistro ang lahat nang isang beses, anumang oras sa loob ng window. Walang naitutulong ang bilis.\n3. Pagkasara, gagawin ang bunutan at ibubunyag ang lihim, kaya kahit sino ay puwedeng ulitin ang kalkulasyon sa telepono niya at makuha ang parehong resulta.\n4. Ang appointment ay pag-aari ng may-ari at hindi maililipat. Kapag kinansela, awtomatiko itong mapupunta sa kasunod sa pila.';

  @override
  String get aboutFairTitle =>
      'Bakit hindi kung sino ang nauna? Patas ba ang bunutan?';

  @override
  String get aboutFairBody =>
      '• Kapag mas kaunti ang slot kaysa sa aplikante, ginagantimpalaan ng unahan ang mga bot, mas mabilis na internet at mga broker na umaagaw ng lahat ng slot sa unang segundo para ibenta muli.\n• Sa bunutan, lahat ng nagparehistro bago ang deadline ay may eksaktong parehong tsansa. Walang napapala sa maagang pagpaparehistro at walang nawawala sa huli; pampubliko ang deadline.\n• Sa weighted mode, ang mga natalo dati ay may dagdag na tsansa, hanggang 5x.\n• Kahit sino ay puwedeng mag-verify ng bunutan nang mag-isa.\n• Kung sapat ang slot para sa lahat, puwedeng piliin ng organisasyon ang \"kung sino ang nauna\".';

  @override
  String get aboutSignOut => 'Mag-sign out';

  @override
  String get orgTitle => 'Organisasyon';

  @override
  String get orgNotFound => 'Walang organisasyong may ganitong code.';

  @override
  String get orgYouAdmin => 'Ikaw ang namamahala sa organisasyong ito';

  @override
  String get orgYouStaff => 'Nagtatrabaho ka sa organisasyong ito';

  @override
  String get orgManage => 'Pamahalaan ang organisasyon at mga serbisyo';

  @override
  String get orgNoServices => 'Wala pang serbisyo.';

  @override
  String get orgNoWindow => 'Walang registration window sa ngayon';

  @override
  String orgDrawn(String slots) {
    return 'Tapos na ang bunutan · $slots slot';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Bukas ang rehistro hanggang $time · $slots slot · $count nakarehistro';
  }

  @override
  String get orgClosed => 'Tapos na ang rehistro · hinihintay ang bunutan';

  @override
  String get orgOpen => 'Bukas';

  @override
  String get orgClosedChip => 'Sarado';

  @override
  String get winTitle => 'Mga appointment';

  @override
  String get winDrawn => 'Tapos na ang bunutan';

  @override
  String get winOpen => 'Bukas ang rehistro';

  @override
  String get winClosed => 'Sarado ang rehistro';

  @override
  String winClosesAt(String time) {
    return 'Magsasara ang rehistro: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Nagsara ang rehistro: $time';
  }

  @override
  String get winCommitLabel =>
      'Fingerprint ng lihim na numero, inilathala bago ang rehistro';

  @override
  String get winCloseAndAssign =>
      'Isara ang rehistro at ipamahagi ang mga slot';

  @override
  String get winCloseAndDraw => 'Isara ang rehistro at gawin ang bunutan';

  @override
  String get winDrawConfirmTitle => 'Gawin ang bunutan?';

  @override
  String get winDrawConfirmBody =>
      'Agad na magsasara ang rehistro. Hindi na ito maibabalik.';

  @override
  String get winDrawDone => 'Tapos na ang bunutan';

  @override
  String get winCounterCheck => 'Pag-check sa counter';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Nakarehistro na ang account na ito o ang $idLabel. Isang rehistro bawat tao.';
  }

  @override
  String get winIdentifier => 'identifier';

  @override
  String get winClosedNotRegistered =>
      'Sarado na ang rehistro. Hindi ka nagparehistro sa window na ito.';

  @override
  String get winRegisterOnce => 'Magparehistro nang isang beses';

  @override
  String get winNoRush =>
      'Hindi kailangang magmadali: pantay ang unang nagparehistro at ang huli.';

  @override
  String get winFullName => 'Buong pangalan';

  @override
  String get winEnterName => 'Ilagay ang pangalan mo';

  @override
  String get winIdentHelper =>
      'Iniimbak bilang naka-encrypt na fingerprint, hindi bilang numero. Hihingin ito sa iyo sa counter.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Ilagay ang $idLabel';
  }

  @override
  String get winRegister => 'Magparehistro';

  @override
  String get winYouCancelled =>
      'Kinansela mo ang rehistro mo sa window na ito.';

  @override
  String get winCancelConfirmTitle => 'Kanselahin ang rehistro?';

  @override
  String get winCancelLoseSlot =>
      'Mapupunta ang slot mo sa kasunod sa pila at hindi na ito mababawi.';

  @override
  String get winCancelNoDraw => 'Hindi ka kasali sa bunutan.';

  @override
  String get winCancelled => 'Kinansela';

  @override
  String get winCancelMine => 'Kanselahin ang rehistro ko';

  @override
  String get winYouAreRegistered => 'Nakarehistro ka';

  @override
  String winDrawAfter(String time) {
    return 'Gagawin ang bunutan pagkatapos ng $time. Bumalik ka noon para makita ang resulta mo.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'May $count tsansa ka dahil hindi ka nanalo sa mga naunang window.',
      one: 'May 1 tsansa ka',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Nasa waiting list ka';

  @override
  String winWaitlistRank(int rank) {
    return 'Ang puwesto mo ay $rank. Kapag nagkansela ang nauna sa iyo, awtomatikong mapupunta sa iyo ang slot niya.';
  }

  @override
  String get winYouGotSlot => 'May appointment ka';

  @override
  String get winShowCode =>
      'Ipakita ang code na ito sa counter. Hindi ito maililipat sa iba.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Ipakita ang code na ito kasama ang $idLabel mo sa counter. Hindi ito maililipat sa iba.';
  }

  @override
  String get winStatAttempts => 'Mga request na naipadala';

  @override
  String get winStatRegistered => 'Nakarehistro';

  @override
  String get winStatRejected => 'Mga dobleng tinanggihan';

  @override
  String get winStatSlots => 'Mga bakanteng slot';

  @override
  String get winBoardTitle => 'Pampublikong resulta';

  @override
  String get winBoardHint =>
      'Pindutin nang matagal ang pangalan para kanselahin ang appointment niya (hal. hindi sumipot).';

  @override
  String get winBoardEmpty => 'Walang nagparehistro.';

  @override
  String get winStatusCancelled => 'Kinansela';

  @override
  String get winStatusWaitlist => 'Waiting list';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tsansa',
      one: '1 tsansa',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Ikaw';

  @override
  String winCancelEntryTitle(String name) {
    return 'Kanselahin ang appointment ni $name?';
  }

  @override
  String get winCancelEntryBody => 'Mapupunta ito sa kasunod sa pila.';

  @override
  String get winVerifyBadCommit =>
      'Hindi tugma ang lihim na numero sa fingerprint na inilathala bago ang rehistro.';

  @override
  String get winVerifyOk =>
      'Tugma ang lihim na numero sa fingerprint, at eksaktong tugma ang ayos na kinalkula sa telepono mo sa inilathala.';

  @override
  String get winVerifyBadOrder =>
      'Tama ang lihim na numero, pero hindi tugma ang inilathalang ayos sa kalkulasyon!';

  @override
  String get winVerifyTitle => 'Huwag magtiwala kaninuman: i-verify mo mismo';

  @override
  String get winVerifyBody =>
      'Ito ang lihim na numerong ibinunyag pagkatapos ng bunutan. Kinakalkula ng telepono mo ang ayos mula rito nang hindi nagtatanong sa server.';

  @override
  String get winVerifyButton => 'Kalkulahin muli sa telepono ko';

  @override
  String get counterTitle => 'Pag-check sa counter';

  @override
  String get counterCode => 'Code ng appointment';

  @override
  String counterShownIdent(String idLabel) {
    return 'Ipinakitang $idLabel';
  }

  @override
  String get counterCheck => 'I-check';

  @override
  String get counterValid => 'Valid na appointment';

  @override
  String get counterNoMatch =>
      'Walang tugma: mali ang code, kinansela, o hindi pag-aari ng taong ito.';

  @override
  String get adminNewOrg => 'Bagong organisasyon';

  @override
  String get adminNewOrgIntro =>
      'Gumagana ang app para sa anumang organisasyong nag-iiskedyul ng appointment. Pinakanakakatulong ito kapag mas malaki ang demand sa mga slot mo kaysa sa kaya mong pagsilbihan: tinatapos ng bunutan ang unahan, booking ng bot at muling pagbebenta ng slot.';

  @override
  String get adminOrgDetails => 'Detalye ng organisasyon';

  @override
  String get adminOrgName => 'Pangalan ng organisasyon';

  @override
  String get adminOrgNameHint => 'Klinika ni Dr. Sami';

  @override
  String get adminEnterName => 'Ilagay ang pangalan';

  @override
  String get adminShareCode => 'Share code';

  @override
  String get adminShareCodeHelper => 'Ita-type ng mga customer ang code na ito';

  @override
  String get adminSlugInvalid =>
      'Maliliit na letrang Ingles, numero at gitling (3–30)';

  @override
  String get adminShortDescOptional => 'Maikling paglalarawan (opsyonal)';

  @override
  String get adminCreate => 'Gumawa';

  @override
  String get adminShareTitle => 'Ibahagi ang organisasyon mo sa mga customer';

  @override
  String get adminShareHint =>
      'Ita-type ng mga customer ang code na ito sa \"Maghanap ng organisasyon\".';

  @override
  String get adminServices => 'Mga serbisyo';

  @override
  String get adminNoServices => 'Wala pang serbisyo';

  @override
  String get adminEdit => 'I-edit';

  @override
  String get adminOpenWindowTooltip => 'Magbukas ng registration window';

  @override
  String get adminAddService => 'Magdagdag ng serbisyo';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Chine-check ng staff ang appointment sa counter at kinakansela ang hindi sumipot. Pinamamahalaan ng admin ang lahat. Kailangang mag-sign in muna sa app ang tao nang isang beses bago maidagdag.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Staff';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Customer';

  @override
  String get adminAdded => 'Naidagdag';

  @override
  String get adminAdd => 'Idagdag';

  @override
  String get adminNewService => 'Bagong serbisyo';

  @override
  String get adminEditService => 'I-edit ang serbisyo';

  @override
  String get adminServiceDetails => 'Detalye ng serbisyo';

  @override
  String get adminServiceName => 'Pangalan ng serbisyo';

  @override
  String get adminServiceNameHint => 'Unang pagbisita';

  @override
  String get adminBranchOptional => 'Sangay o lokasyon (opsyonal)';

  @override
  String get adminDescOptional => 'Paglalarawan (opsyonal)';

  @override
  String get adminAllocationMode => 'Paano ipinamamahagi ang mga slot';

  @override
  String get adminPreventDuplicates => 'Pigilan ang dobleng rehistro';

  @override
  String get adminPreventDuplicatesHelp =>
      'Palagi: isang rehistro bawat account. Puwede ka ring humingi ng numerong chine-check sa counter, para hindi makapagparehistro ang isang tao gamit ang maraming account.';

  @override
  String get adminRequireId => 'Hingan ang customer ng ID number';

  @override
  String get adminFieldName => 'Pangalan ng field';

  @override
  String get adminFieldNameHint => 'ID number, file number, student number…';

  @override
  String get adminEnterFieldName => 'Ilagay ang pangalan ng field';

  @override
  String get adminSave => 'I-save';

  @override
  String get adminSaved => 'Na-save';

  @override
  String adminWindowTitle(String name) {
    return 'Window: $name';
  }

  @override
  String get adminWhenCloses => 'Kailan magsasara ang rehistro?';

  @override
  String get adminFifoCloseHint =>
      'Puwede mo ring ipamahagi ang mga slot nang mas maaga mula sa page ng window.';

  @override
  String get adminLotteryCloseHint =>
      'Pagkatapos, pindutin ang \"Gawin ang bunutan\" sa page ng window. Puwede mo rin itong gawin nang mas maaga.';

  @override
  String get adminSlotsToHandOut => 'Mga slot na ipamamahagi';

  @override
  String adminFromDay(String date) {
    return 'Mula $date';
  }

  @override
  String get adminDaysCount => 'Bilang ng araw';

  @override
  String adminFromTime(String time) {
    return 'Mula $time';
  }

  @override
  String adminToTime(String time) {
    return 'Hanggang $time';
  }

  @override
  String get adminSlotLength => 'Haba ng slot';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuto',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kabuuan: $count slot',
      one: 'Kabuuan: 1 slot',
      zero: 'Walang slot',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Dapat ang unang slot ay pagkatapos magsara ang rehistro.';

  @override
  String adminMaxSlots(int max) {
    return 'Hanggang $max slot bawat window.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count pa';
  }

  @override
  String get adminRegistrationOpened => 'Nabuksan ang rehistro';

  @override
  String get adminOpenAndPublish =>
      'Buksan ang rehistro at ilathala ang fingerprint ng lihim';

  @override
  String get plansNameFree => 'Libre';

  @override
  String get plansNameFair => 'Patas';

  @override
  String get plansNameSeniority => 'Seniority';

  @override
  String get plansTitle => 'Mga plan at presyo';

  @override
  String get plansHero =>
      'Ang organisasyon ang nagbabayad ng plan. Laging libre ang pagpaparehistro ng mga customer.';

  @override
  String plansCurrentIs(String plan) {
    return 'Kasalukuyang plan: $plan';
  }

  @override
  String get plansCurrent => 'Kasalukuyang plan';

  @override
  String get plansUpgrade => 'I-upgrade';

  @override
  String get plansChoose => 'Piliin';

  @override
  String plansUpgraded(String plan) {
    return 'Nasa $plan plan na ang organisasyon mo';
  }

  @override
  String get plansFreePrice => 'Libre';

  @override
  String plansPerMonth(String price) {
    return '$price / buwan';
  }

  @override
  String get plansSuitsFree =>
      'Para sa mga lugar na bihirang lumampas ang demand sa mga slot: kung sino ang nauna.';

  @override
  String get plansSuitsFair =>
      'Para sa mataong lugar kung saan nag-uunahan ang mga tao sa slot: tinatapos ng patas at nasusuring bunutan ang unahan at ang mga bot.';

  @override
  String get plansSuitsSeniority =>
      'Para sa kakaunting slot kung saan may laging natatalo: ang pinakamatagal nang naghihintay ay may garantisadong turn.';

  @override
  String get plansFeatFifo => 'Kung sino ang nauna';

  @override
  String get plansFeatOneEntry => 'Isang entry bawat ID';

  @override
  String get plansFeatSlotOwner =>
      'Nakatali ang slot sa may-ari nito, sinusuri sa counter';

  @override
  String get plansFeatReassign =>
      'Awtomatikong naibibigay muli ang mga kinanselang slot';

  @override
  String get plansFeatLottery =>
      'Bunutan: walang unahan sa unang segundo ng pagbubukas';

  @override
  String get plansFeatWeighted =>
      'May-timbang na bunutan (mas maraming tsansa ang mga priority group)';

  @override
  String get plansFeatVerifiable => 'Bunutang masusuri ng kahit sino';

  @override
  String get plansFeatNoSprint =>
      'Walang karera sa segundong magbukas ang registration';

  @override
  String get plansFeatBots => 'Isang entry lang ang mga bot, gaya ng lahat';

  @override
  String get plansFeatSeniority =>
      'Bunutan na may seniority sa paghihintay: pagkatapos ng N sunod-sunod na talo, garantisadong slot';

  @override
  String get plansFeatNoShow => 'Naka-block nang 14 na araw ang hindi sumipot';

  @override
  String get plansCompareTitle => 'Patas na paghahambing';

  @override
  String get plansRowPrice => 'Libreng pagpaparehistro para sa mga customer';

  @override
  String get plansRowOneEntry => 'Isang entry bawat tao';

  @override
  String get plansRowNoRace => 'Walang unahan sa unang segundo';

  @override
  String get plansRowBots => 'Walang kalamangan ang mga bot';

  @override
  String get plansRowVerifiable => 'Masusuri ang resulta';

  @override
  String get plansRowPriority => 'Ginagantimpalaan ang mga naghintay';

  @override
  String get plansRowLosers =>
      'Garantisadong slot pagkatapos ng paulit-ulit na talo';

  @override
  String get plansRowNoShow => 'Parusa sa hindi sumipot';

  @override
  String get plansCompareLegend =>
      '✓ kasama · ◐ bahagya (mas maraming tsansa ang may-timbang na bunutan, hindi garantiya) · ✗ hindi kasama';

  @override
  String get plansNote =>
      'Laging libre ang pagpaparehistro ng mga customer. Buwan-buwang nare-renew ang subscription sa Google Play at puwedeng kanselahin anumang oras.';

  @override
  String get plansTestMode => 'Test mode: walang totoong bayad';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Ang plan mo ang nagpapasya kung aling allocation mode ang magagamit ng mga serbisyo mo.';

  @override
  String get adminPlansButton => 'Mga plan at presyo';

  @override
  String adminNeedsPlan(String plan) {
    return 'kailangan ng $plan';
  }

  @override
  String get adminSeniorTitle => 'Seniority sa paghihintay';

  @override
  String get adminSeniorAfter => 'Mga talo bago ang garantisadong slot';

  @override
  String get adminSeniorAfterHelp =>
      'Ang natalo sa ganito karaming bunutan nang sunod-sunod ang unang makakakuha ng slot (2–10).';

  @override
  String get adminSeniorShare => 'Max % ng garantisadong slot';

  @override
  String get adminSeniorShareHelp =>
      'Ang natitira ay binubunot gaya ng dati (10–100).';

  @override
  String get adminSeniorDays => 'Mga araw bago mag-expire ang mga talo';

  @override
  String get adminSeniorDaysHelp =>
      'Hindi na binibilang ang mas lumang talo (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Naka-block nang 14 na araw ang hindi sumipot sa slot nila; minamarkahan ng staff ang no-show sa counter.';

  @override
  String get adminSeniorNeedsId =>
      'Kailangan para sa seniority, para sumunod sa tao ang mga talo.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Maglagay ng buong numero mula $min hanggang $max';
  }

  @override
  String get aboutPlansTitle => 'Mga plan';

  @override
  String get aboutPlansBody =>
      'Pumipili ng plan ang mga organisasyon; laging libre ang pagpaparehistro ng mga customer.';

  @override
  String get aboutPlanFree => 'kung sino ang nauna.';

  @override
  String get aboutPlanFair =>
      'bawat buwan: bunutan, may-timbang na bunutan, nasusuring bunutan, walang unahan, isang entry lang ang mga bot.';

  @override
  String get aboutPlanSeniority =>
      'bawat buwan: lahat ng nasa Patas, dagdag ang garantisadong slot pagkatapos ng paulit-ulit na talo at block sa hindi sumipot.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Seniority sa paghihintay: ang sinumang natalo sa $after bunutan nang sunod-sunod ay may garantisadong slot ngayon. Hanggang $share% ng mga slot ay napupunta sa pinakamatagal nang naghihintay, ang natitira ay sa bunutan.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Naghintay ka na ng $n round.',
      one: 'Naghintay ka na ng 1 round.',
      zero: 'Hindi ka pa natatalo sa bunutan.',
    );
    return '$_temp0 Pagkatapos ng $after sunod-sunod na talo, garantisado na ang slot mo.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n sa $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Kwalipikado ka sa garantisadong slot ngayong round (hanggang $share% ng mga slot ay napupunta sa pinakamatagal nang naghihintay).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seniority · naghintay ng $n round',
      one: 'Seniority · naghintay ng 1 round',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Unang niraranggo ang mga row na may markang Seniority (pinakamaraming talo muna), saka ang lahat ng iba ayon sa score sa bunutan. Kinukuwenta rin ito muli ng pagsusuri.';

  @override
  String get counterMarkNoShow => 'Markahan bilang no-show';

  @override
  String get counterNoShowTitle => 'Markahan bilang no-show?';

  @override
  String get counterNoShowBody =>
      'Gamitin lang ito kung hindi dumating ang tao. Sa seniority mode, maba-block siya sa serbisyong ito nang 14 na araw.';

  @override
  String get counterNoShowDone => 'Namarkahan bilang no-show';

  @override
  String get counterNoShowFailed => 'Walang tugmang appointment na mamarkahan';
}
