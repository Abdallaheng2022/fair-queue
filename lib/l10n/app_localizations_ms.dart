// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appName => 'Giliran Adil';

  @override
  String get notConfigured =>
      'Binaan ini tiada alamat pelayan.\nBina semula dengan SUPABASE_URL dan SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Disalin';

  @override
  String get retry => 'Cuba lagi';

  @override
  String get cancel => 'Batal';

  @override
  String get confirm => 'Sahkan';

  @override
  String get language => 'Bahasa';

  @override
  String get systemLanguage => 'Bahasa peranti';

  @override
  String get modeLottery => 'Cabutan undi';

  @override
  String get modeWeighted => 'Cabutan undi berwajaran';

  @override
  String get modeFifo => 'Siapa cepat dia dapat';

  @override
  String get modeLotteryHelp =>
      'Semua orang mendaftar dalam satu tempoh, kemudian cabutan undi yang boleh disahkan sesiapa. Masa pendaftaran tidak penting.';

  @override
  String get modeWeightedHelp =>
      'Seperti cabutan undi, tetapi mereka yang kalah dalam tempoh sebelumnya mendapat peluang lebih besar (sehingga 5 kali).';

  @override
  String get modeFifoHelp =>
      'Sesiapa yang mendaftar dahulu mendapat slot pertama. Sesuai apabila slot mencukupi untuk semua.';

  @override
  String get errNotAllowed => 'Anda tiada kebenaran untuk tindakan ini.';

  @override
  String get errWindowClosed => 'Tempoh pendaftaran telah ditutup.';

  @override
  String get errWindowOpen =>
      'Perkhidmatan ini sudah ada tempoh yang dibuka. Jalankan cabutannya dahulu.';

  @override
  String get errUserNotFound =>
      'Tiada pengguna dengan e-mel ini. Mereka perlu log masuk ke aplikasi sekali dahulu.';

  @override
  String get errInvalidInput => 'Data tidak sah. Semak medan.';

  @override
  String get errSignIn => 'Log masuk dahulu.';

  @override
  String get errSlugTaken =>
      'Kod organisasi ini sudah digunakan. Pilih yang lain.';

  @override
  String get errSlugFormat =>
      'Kod: huruf Inggeris kecil, angka dan tanda sempang, 3 hingga 30 aksara.';

  @override
  String get errLogin => 'E-mel atau kata laluan salah.';

  @override
  String get errOffline => 'Tiada sambungan internet.';

  @override
  String errGeneric(String details) {
    return 'Berlaku ralat: $details';
  }

  @override
  String get modeSeniority => 'Cabutan undi dengan kekananan menunggu';

  @override
  String get modeSeniorityHelp =>
      'Cabutan undi, tetapi sesiapa yang kalah beberapa kali berturut-turut mendapat slot terjamin pada kali seterusnya. Tiada siapa menunggu selama-lamanya.';

  @override
  String get errPlanRequired =>
      'Mod peruntukan ini tiada dalam pelan organisasi anda. Naik taraf pelan dahulu.';

  @override
  String get errNoShowPenalty =>
      'Anda tidak hadir pada janji temu terakhir, jadi anda tidak boleh mendaftar untuk perkhidmatan ini selama beberapa hari.';

  @override
  String get errIdRequired =>
      'Mod kekananan memerlukan medan ID (cth. nombor kad pengenalan) supaya setiap orang dikira sekali.';

  @override
  String get errPlanLimit =>
      'Anda telah mencapai had pelan anda. Naik taraf pelan untuk menambah lagi.';

  @override
  String get plansNameBusiness => 'Perniagaan';

  @override
  String get plansSuitsBusiness =>
      'Untuk pusat besar yang melayan ribuan pelanggan setiap bulan.';

  @override
  String plansMonthly(String n) {
    return 'Sehingga $n pendaftaran sebulan';
  }

  @override
  String get plansMonthlyUnlimited => 'Pendaftaran tanpa had';

  @override
  String get plansVolumeNote =>
      'Harga mengikut saiz anda: apabila pelanggan melebihi pelan, anda beralih ke pelan seterusnya. Tiada pelanggan yang ditolak.';

  @override
  String usageOf(String used, String limit) {
    return 'Bulan ini: $used daripada $limit pendaftaran';
  }

  @override
  String usageUnlimited(String used) {
    return 'Bulan ini: $used pendaftaran';
  }

  @override
  String get usageNear =>
      'Anda telah menggunakan sebahagian besar pelan bulan ini. Naik taraf untuk terus membuka tetingkap.';

  @override
  String usageGrace(String date) {
    return 'Anda melepasi had pelan. Pelanggan masih boleh mendaftar, dan anda boleh membuka tetingkap baharu sehingga $date. Selepas itu, naik taraf pelan.';
  }

  @override
  String get usageBlocked =>
      'Anda melepasi had pelan. Naik taraf untuk membuka tetingkap baharu. Tetingkap yang dibuka dan temu janji tidak terjejas.';

  @override
  String get errStoreUnavailable =>
      'Google Play tidak tersedia pada peranti ini. Pasang atau kemas kini Google Play, kemudian cuba lagi.';

  @override
  String get homeNavEntries => 'Tempahan';

  @override
  String get homeNavOrgs => 'Organisasi';

  @override
  String get homeNavAbout => 'Perihal';

  @override
  String get aboutDeleteAccount => 'Padam akaun saya';

  @override
  String get aboutDeleteTitle => 'Padam akaun anda?';

  @override
  String get aboutDeleteBody =>
      'Akaun dan pendaftaran anda akan dipadam secara kekal, bersama organisasi yang anda satu-satunya pentadbir. Ini tidak boleh dibatalkan.';

  @override
  String get authTagline =>
      'Janji temu tanpa berebut dan tanpa ulat, untuk mana-mana organisasi yang melayan pelanggan.';

  @override
  String get authConfirmSent =>
      'Kami telah menghantar pautan pengesahan ke e-mel anda. Bukanya pada telefon ini dan aplikasi akan log masuk anda.';

  @override
  String get authEmail => 'E-mel';

  @override
  String get authEmailInvalid => 'E-mel tidak sah';

  @override
  String get authPassword => 'Kata laluan';

  @override
  String authPasswordShort(int count) {
    return 'Sekurang-kurangnya $count aksara';
  }

  @override
  String get authSignUp => 'Cipta akaun';

  @override
  String get authSignIn => 'Log masuk';

  @override
  String get authHaveAccount => 'Sudah ada akaun: log masuk';

  @override
  String get authNoAccount => 'Belum ada akaun: cipta satu';

  @override
  String get homeTabExplore => 'Cari';

  @override
  String get homeTabEntries => 'Tempahan saya';

  @override
  String get homeTabOrgs => 'Organisasi saya';

  @override
  String get homeTabAbout => 'Perihal';

  @override
  String get homeExploreTitle => 'Cari organisasi';

  @override
  String get homeExploreHero =>
      'Hai! Masukkan kod organisasi untuk melihat perkhidmatannya dan mendaftar.';

  @override
  String get homeEnterCode => 'Masukkan kod organisasi';

  @override
  String get homeEnterCodeHelp =>
      'Organisasi memberi anda kod seperti clinic-sami, atau kod QR untuk diimbas.';

  @override
  String get homeOpen => 'Buka';

  @override
  String get homeExploreNote =>
      'Aplikasi umum untuk mana-mana organisasi, paling berguna apabila permintaan melebihi slot yang ada. Butiran di \"Perihal\".';

  @override
  String get homeEntriesHero =>
      'Semua janji temu yang anda daftar dan keputusannya.';

  @override
  String get homeEntriesEmpty =>
      'Anda belum mendaftar untuk sebarang janji temu.';

  @override
  String get homeStatusCancelled => 'Dibatalkan';

  @override
  String homeStatusRegistered(String time) {
    return 'Berdaftar · cabutan $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Janji temu anda: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Senarai menunggu · kedudukan anda $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organisasi yang anda urus atau tempat anda bekerja.';

  @override
  String get homeRoleAdmin => 'Pentadbir';

  @override
  String get homeRoleStaff => 'Kakitangan';

  @override
  String get homeOrgsEmpty =>
      'Anda tidak mengurus sebarang organisasi. Jika anda membuat janji temu untuk pelanggan, cipta organisasi anda.';

  @override
  String get homeCreateOrg => 'Cipta organisasi baharu';

  @override
  String get aboutHero =>
      'Janji temu yang adil: tanpa berebut, tanpa bot, tanpa ulat.';

  @override
  String get aboutWhoTitle => 'Untuk siapa aplikasi ini?';

  @override
  String get aboutWhoBody =>
      'Mana-mana organisasi yang membuat janji temu untuk pelanggan: klinik, universiti, pusat latihan, kedai, pejabat perkhidmatan atau agensi kerajaan.';

  @override
  String get aboutWhereTitle => 'Di mana ia paling membantu?';

  @override
  String get aboutWhereBody =>
      'Apabila permintaan melebihi slot yang ada, orang berebut pada saat pertama, bot merampas slot dan ulat menjualnya semula:';

  @override
  String get aboutWhereList =>
      '• Doktor yang penuh berbulan-bulan\n• Pendaftaran kursus dengan tempat terhad\n• Pelancaran produk terhad\n• Perkhidmatan awam yang sesak';

  @override
  String get aboutWhenNotTitle => 'Bila anda tidak memerlukannya?';

  @override
  String get aboutWhenNotBody =>
      'Jika slot anda mencukupi untuk semua, mana-mana aplikasi tempahan biasa sudah memadai. Anda juga boleh memilih \"siapa cepat dia dapat\" di sini dan ia berfungsi seperti tempahan biasa.';

  @override
  String get aboutHowTitle => 'Bagaimana ia berfungsi?';

  @override
  String get aboutHowBody =>
      '1. Organisasi membuka tempoh pendaftaran dan menerbitkan cap jari bagi nombor rahsia sebelum pendaftaran bermula.\n2. Setiap orang mendaftar sekali, bila-bila masa dalam tempoh itu. Kepantasan tidak membantu.\n3. Selepas ditutup, cabutan dijalankan dan nombor rahsia didedahkan, jadi sesiapa boleh mengulang pengiraan di telefon mereka dan mendapat keputusan yang sama.\n4. Janji temu milik pemiliknya dan tidak boleh dipindahkan. Jika dibatalkan, ia diberi secara automatik kepada giliran seterusnya.';

  @override
  String get aboutFairTitle =>
      'Kenapa bukan siapa cepat dia dapat? Adakah cabutan undi adil?';

  @override
  String get aboutFairBody =>
      '• Apabila slot lebih sedikit daripada pemohon, siapa cepat dia dapat memberi ganjaran kepada bot, internet lebih laju dan ulat yang merampas setiap slot pada saat pertama lalu menjualnya semula.\n• Dalam cabutan undi, semua yang mendaftar sebelum tarikh akhir mempunyai peluang yang sama tepat. Mendaftar awal tidak memberi kelebihan dan mendaftar lewat tidak merugikan; tarikh akhir adalah umum.\n• Dalam mod berwajaran, mereka yang kalah sebelum ini mendapat peluang tambahan, sehingga 5x.\n• Sesiapa boleh mengesahkan cabutan sendiri.\n• Jika slot mencukupi untuk semua, organisasi boleh memilih \"siapa cepat dia dapat\".';

  @override
  String get aboutSignOut => 'Log keluar';

  @override
  String get orgTitle => 'Organisasi';

  @override
  String get orgNotFound => 'Tiada organisasi dengan kod ini.';

  @override
  String get orgYouAdmin => 'Anda mengurus organisasi ini';

  @override
  String get orgYouStaff => 'Anda bekerja di organisasi ini';

  @override
  String get orgManage => 'Urus organisasi dan perkhidmatan';

  @override
  String get orgNoServices => 'Belum ada perkhidmatan.';

  @override
  String get orgNoWindow => 'Tiada tempoh pendaftaran sekarang';

  @override
  String orgDrawn(String slots) {
    return 'Cabutan selesai · $slots slot';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Pendaftaran dibuka hingga $time · $slots slot · $count berdaftar';
  }

  @override
  String get orgClosed => 'Pendaftaran tamat · menunggu cabutan';

  @override
  String get orgOpen => 'Dibuka';

  @override
  String get orgClosedChip => 'Ditutup';

  @override
  String get winTitle => 'Janji temu';

  @override
  String get winDrawn => 'Cabutan selesai';

  @override
  String get winOpen => 'Pendaftaran dibuka';

  @override
  String get winClosed => 'Pendaftaran ditutup';

  @override
  String winClosesAt(String time) {
    return 'Pendaftaran ditutup: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Pendaftaran ditutup pada: $time';
  }

  @override
  String get winCommitLabel =>
      'Cap jari nombor rahsia, diterbitkan sebelum pendaftaran';

  @override
  String get winCloseAndAssign => 'Tutup pendaftaran dan agihkan slot';

  @override
  String get winCloseAndDraw => 'Tutup pendaftaran dan jalankan cabutan';

  @override
  String get winDrawConfirmTitle => 'Jalankan cabutan?';

  @override
  String get winDrawConfirmBody =>
      'Pendaftaran akan ditutup serta-merta. Ini tidak boleh dibuat asal.';

  @override
  String get winDrawDone => 'Cabutan selesai';

  @override
  String get winCounterCheck => 'Semakan kaunter';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Akaun ini atau $idLabel sudah berdaftar. Satu pendaftaran bagi setiap orang.';
  }

  @override
  String get winIdentifier => 'pengenal';

  @override
  String get winClosedNotRegistered =>
      'Pendaftaran ditutup. Anda tidak mendaftar untuk tempoh ini.';

  @override
  String get winRegisterOnce => 'Daftar sekali';

  @override
  String get winNoRush =>
      'Tidak perlu tergesa-gesa: yang pertama mendaftar sama dengan yang terakhir.';

  @override
  String get winFullName => 'Nama penuh';

  @override
  String get winEnterName => 'Masukkan nama anda';

  @override
  String get winIdentHelper =>
      'Disimpan sebagai cap jari tersulit, bukan sebagai nombor. Anda akan diminta menunjukkannya di kaunter.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Masukkan $idLabel';
  }

  @override
  String get winRegister => 'Daftar';

  @override
  String get winYouCancelled =>
      'Anda telah membatalkan pendaftaran dalam tempoh ini.';

  @override
  String get winCancelConfirmTitle => 'Batalkan pendaftaran?';

  @override
  String get winCancelLoseSlot =>
      'Slot anda akan diberi kepada giliran seterusnya dan tidak boleh dipulihkan.';

  @override
  String get winCancelNoDraw => 'Anda tidak akan menyertai cabutan.';

  @override
  String get winCancelled => 'Dibatalkan';

  @override
  String get winCancelMine => 'Batalkan pendaftaran saya';

  @override
  String get winYouAreRegistered => 'Anda sudah berdaftar';

  @override
  String winDrawAfter(String time) {
    return 'Cabutan dijalankan selepas $time. Kembali nanti untuk melihat keputusan anda.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Anda ada $count peluang kerana tidak menang dalam tempoh sebelumnya.',
      one: 'Anda ada 1 peluang',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Anda dalam senarai menunggu';

  @override
  String winWaitlistRank(int rank) {
    return 'Kedudukan anda $rank. Jika seseorang di hadapan anda membatalkan, slotnya berpindah kepada anda secara automatik.';
  }

  @override
  String get winYouGotSlot => 'Anda mendapat janji temu';

  @override
  String get winShowCode =>
      'Tunjukkan kod ini di kaunter. Ia tidak boleh dipindahkan kepada orang lain.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Tunjukkan kod ini bersama $idLabel anda di kaunter. Ia tidak boleh dipindahkan kepada orang lain.';
  }

  @override
  String get winStatAttempts => 'Permintaan dihantar';

  @override
  String get winStatRegistered => 'Berdaftar';

  @override
  String get winStatRejected => 'Pendua ditolak';

  @override
  String get winStatSlots => 'Slot tersedia';

  @override
  String get winBoardTitle => 'Keputusan awam';

  @override
  String get winBoardHint =>
      'Tekan lama pada nama untuk membatalkan janji temunya (cth. tidak hadir).';

  @override
  String get winBoardEmpty => 'Tiada sesiapa mendaftar.';

  @override
  String get winStatusCancelled => 'Dibatalkan';

  @override
  String get winStatusWaitlist => 'Senarai menunggu';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peluang',
      one: '1 peluang',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Anda';

  @override
  String winCancelEntryTitle(String name) {
    return 'Batalkan janji temu $name?';
  }

  @override
  String get winCancelEntryBody => 'Ia akan diberi kepada giliran seterusnya.';

  @override
  String get winVerifyBadCommit =>
      'Nombor rahsia tidak sepadan dengan cap jari yang diterbitkan sebelum pendaftaran.';

  @override
  String get winVerifyOk =>
      'Nombor rahsia sepadan dengan cap jari, dan susunan yang dikira di telefon anda sama tepat dengan yang diterbitkan.';

  @override
  String get winVerifyBadOrder =>
      'Nombor rahsia betul, tetapi susunan yang diterbitkan tidak sepadan dengan pengiraan!';

  @override
  String get winVerifyTitle => 'Jangan percaya sesiapa: sahkan sendiri';

  @override
  String get winVerifyBody =>
      'Ini nombor rahsia yang didedahkan selepas cabutan. Telefon anda mengira susunan daripadanya tanpa bertanya kepada pelayan.';

  @override
  String get winVerifyButton => 'Kira semula di telefon saya';

  @override
  String get counterTitle => 'Semakan kaunter';

  @override
  String get counterCode => 'Kod janji temu';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel yang ditunjukkan';
  }

  @override
  String get counterCheck => 'Semak';

  @override
  String get counterValid => 'Janji temu sah';

  @override
  String get counterNoMatch =>
      'Tidak sepadan: kod salah, dibatalkan atau bukan milik orang ini.';

  @override
  String get adminNewOrg => 'Organisasi baharu';

  @override
  String get adminNewOrgIntro =>
      'Aplikasi ini sesuai untuk mana-mana organisasi yang menjadualkan janji temu. Ia paling membantu apabila permintaan melebihi kapasiti anda: cabutan undi menamatkan aksi berebut, tempahan oleh bot dan penjualan semula slot.';

  @override
  String get adminOrgDetails => 'Butiran organisasi';

  @override
  String get adminOrgName => 'Nama organisasi';

  @override
  String get adminOrgNameHint => 'Klinik Dr. Sami';

  @override
  String get adminEnterName => 'Masukkan nama';

  @override
  String get adminShareCode => 'Kod kongsi';

  @override
  String get adminShareCodeHelper => 'Pelanggan menaip kod ini';

  @override
  String get adminSlugInvalid =>
      'Huruf Inggeris kecil, angka dan tanda sempang (3–30)';

  @override
  String get adminShortDescOptional => 'Penerangan ringkas (pilihan)';

  @override
  String get adminCreate => 'Cipta';

  @override
  String get adminShareTitle => 'Kongsi organisasi anda dengan pelanggan';

  @override
  String get adminShareHint =>
      'Pelanggan menaip kod ini dalam \"Cari organisasi\".';

  @override
  String get adminServices => 'Perkhidmatan';

  @override
  String get adminNoServices => 'Belum ada perkhidmatan';

  @override
  String get adminEdit => 'Sunting';

  @override
  String get adminOpenWindowTooltip => 'Buka tempoh pendaftaran';

  @override
  String get adminAddService => 'Tambah perkhidmatan';

  @override
  String get adminTeam => 'Pasukan';

  @override
  String get adminTeamHelp =>
      'Kakitangan menyemak janji temu di kaunter dan membatalkan yang tidak hadir. Pentadbir mengurus semuanya. Orang itu perlu log masuk ke aplikasi sekali sebelum ditambah.';

  @override
  String get adminEmail => 'E-mel';

  @override
  String get adminRoleStaff => 'Kakitangan';

  @override
  String get adminRoleAdmin => 'Pentadbir';

  @override
  String get adminRoleCustomer => 'Pelanggan';

  @override
  String get adminAdded => 'Ditambah';

  @override
  String get adminAdd => 'Tambah';

  @override
  String get adminNewService => 'Perkhidmatan baharu';

  @override
  String get adminEditService => 'Sunting perkhidmatan';

  @override
  String get adminServiceDetails => 'Butiran perkhidmatan';

  @override
  String get adminServiceName => 'Nama perkhidmatan';

  @override
  String get adminServiceNameHint => 'Lawatan pertama';

  @override
  String get adminBranchOptional => 'Cawangan atau lokasi (pilihan)';

  @override
  String get adminDescOptional => 'Penerangan (pilihan)';

  @override
  String get adminAllocationMode => 'Cara slot diagihkan';

  @override
  String get adminPreventDuplicates => 'Halang pendaftaran berganda';

  @override
  String get adminPreventDuplicatesHelp =>
      'Sentiasa: satu pendaftaran bagi setiap akaun. Anda juga boleh mewajibkan nombor yang disemak di kaunter, supaya seorang tidak boleh mendaftar dengan beberapa akaun.';

  @override
  String get adminRequireId => 'Minta nombor pengenalan pelanggan';

  @override
  String get adminFieldName => 'Nama medan';

  @override
  String get adminFieldNameHint => 'No. kad pengenalan, no. fail, no. pelajar…';

  @override
  String get adminEnterFieldName => 'Masukkan nama medan';

  @override
  String get adminSave => 'Simpan';

  @override
  String get adminSaved => 'Disimpan';

  @override
  String adminWindowTitle(String name) {
    return 'Tempoh: $name';
  }

  @override
  String get adminWhenCloses => 'Bila pendaftaran ditutup?';

  @override
  String get adminFifoCloseHint =>
      'Anda juga boleh mengagihkan slot lebih awal dari halaman tempoh.';

  @override
  String get adminLotteryCloseHint =>
      'Kemudian tekan \"Jalankan cabutan\" di halaman tempoh. Anda juga boleh menjalankannya lebih awal.';

  @override
  String get adminSlotsToHandOut => 'Slot untuk diagihkan';

  @override
  String adminFromDay(String date) {
    return 'Dari $date';
  }

  @override
  String get adminDaysCount => 'Bilangan hari';

  @override
  String adminFromTime(String time) {
    return 'Dari $time';
  }

  @override
  String adminToTime(String time) {
    return 'Hingga $time';
  }

  @override
  String get adminSlotLength => 'Tempoh slot';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minit',
      one: '1 minit',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jumlah: $count slot',
      one: 'Jumlah: 1 slot',
      zero: 'Tiada slot',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Slot pertama mesti selepas pendaftaran ditutup.';

  @override
  String adminMaxSlots(int max) {
    return 'Maksimum $max slot bagi setiap tempoh.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count lagi';
  }

  @override
  String get adminRegistrationOpened => 'Pendaftaran dibuka';

  @override
  String get adminOpenAndPublish =>
      'Buka pendaftaran dan terbitkan cap jari nombor rahsia';

  @override
  String get plansNameFree => 'Percuma';

  @override
  String get plansNameFair => 'Adil';

  @override
  String get plansNameSeniority => 'Kekananan';

  @override
  String get plansTitle => 'Pelan & harga';

  @override
  String get plansHero =>
      'Organisasi membayar pelan. Pelanggan sentiasa mendaftar secara percuma.';

  @override
  String plansCurrentIs(String plan) {
    return 'Pelan semasa: $plan';
  }

  @override
  String get plansCurrent => 'Pelan semasa';

  @override
  String get plansUpgrade => 'Naik taraf';

  @override
  String get plansChoose => 'Pilih';

  @override
  String plansUpgraded(String plan) {
    return 'Organisasi anda kini menggunakan pelan $plan';
  }

  @override
  String get plansFreePrice => 'Percuma';

  @override
  String plansPerMonth(String price) {
    return '$price / bulan';
  }

  @override
  String get plansSuitsFree =>
      'Untuk tempat yang permintaannya jarang melebihi slot: siapa cepat dia dapat.';

  @override
  String get plansSuitsFair =>
      'Untuk tempat sibuk yang orang berebut slot: cabutan undi yang adil dan boleh disemak menamatkan perlumbaan dan bot.';

  @override
  String get plansSuitsSeniority =>
      'Untuk slot terhad yang sesetengah orang asyik kalah: yang menunggu paling lama mendapat giliran terjamin.';

  @override
  String get plansFeatFifo => 'Siapa cepat dia dapat';

  @override
  String get plansFeatOneEntry => 'Satu penyertaan bagi setiap ID';

  @override
  String get plansFeatSlotOwner =>
      'Slot terikat kepada pemiliknya, disemak di kaunter';

  @override
  String get plansFeatReassign =>
      'Slot yang dibatalkan diagihkan semula secara automatik';

  @override
  String get plansFeatLottery =>
      'Cabutan undi: tiada perlumbaan pada saat pembukaan';

  @override
  String get plansFeatWeighted =>
      'Cabutan undi berwajaran (kumpulan keutamaan mendapat lebih peluang)';

  @override
  String get plansFeatVerifiable =>
      'Cabutan boleh disahkan yang boleh disemak sesiapa';

  @override
  String get plansFeatNoSprint => 'Tiada pecutan pada saat pendaftaran dibuka';

  @override
  String get plansFeatBots =>
      'Bot hanya mendapat satu penyertaan, seperti semua orang';

  @override
  String get plansFeatSeniority =>
      'Cabutan undi dengan kekananan menunggu: selepas N kali kalah berturut-turut, slot terjamin';

  @override
  String get plansFeatNoShow => 'Yang tidak hadir disekat 14 hari';

  @override
  String get plansCompareTitle => 'Perbandingan adil';

  @override
  String get plansRowPrice => 'Pendaftaran percuma untuk pelanggan';

  @override
  String get plansRowOneEntry => 'Satu penyertaan bagi setiap orang';

  @override
  String get plansRowNoRace => 'Tiada perlumbaan pada saat pertama';

  @override
  String get plansRowBots => 'Bot tiada kelebihan';

  @override
  String get plansRowVerifiable => 'Keputusan boleh disahkan';

  @override
  String get plansRowPriority => 'Menghargai mereka yang menunggu';

  @override
  String get plansRowLosers => 'Slot terjamin selepas kalah berulang kali';

  @override
  String get plansRowNoShow => 'Penalti bagi yang tidak hadir';

  @override
  String get plansCompareLegend =>
      '✓ termasuk · ◐ sebahagian (cabutan undi berwajaran memberi lebih peluang, bukan jaminan) · ✗ tidak termasuk';

  @override
  String get plansNote =>
      'Pelanggan sentiasa mendaftar secara percuma. Langganan diperbaharui setiap bulan melalui Google Play dan boleh dibatalkan bila-bila masa.';

  @override
  String get plansTestMode => 'Mod ujian: tiada bayaran sebenar';

  @override
  String get adminPlanTitle => 'Pelan';

  @override
  String get adminPlanHelp =>
      'Pelan anda menentukan mod peruntukan yang boleh digunakan oleh perkhidmatan anda.';

  @override
  String get adminPlansButton => 'Pelan & harga';

  @override
  String adminNeedsPlan(String plan) {
    return 'perlu $plan';
  }

  @override
  String get adminSeniorTitle => 'Kekananan menunggu';

  @override
  String get adminSeniorAfter => 'Kekalahan sebelum slot terjamin';

  @override
  String get adminSeniorAfterHelp =>
      'Sesiapa yang kalah sebanyak ini berturut-turut mendapat slot dahulu (2–10).';

  @override
  String get adminSeniorShare => '% maksimum slot yang dijamin';

  @override
  String get adminSeniorShareHelp =>
      'Selebihnya dicabut undi seperti biasa (10–100).';

  @override
  String get adminSeniorDays => 'Hari sebelum kekalahan tamat tempoh';

  @override
  String get adminSeniorDaysHelp =>
      'Kekalahan yang lebih lama tidak lagi dikira (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Orang yang terlepas slot mereka disekat 14 hari; kakitangan menandakan ketidakhadiran di kaunter.';

  @override
  String get adminSeniorNeedsId =>
      'Diperlukan untuk kekananan, supaya kekalahan mengikut orang itu.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Masukkan nombor bulat dari $min hingga $max';
  }

  @override
  String get aboutPlansTitle => 'Pelan';

  @override
  String get aboutPlansBody =>
      'Organisasi memilih pelan; pelanggan sentiasa mendaftar secara percuma.';

  @override
  String get aboutPlanFree => 'siapa cepat dia dapat.';

  @override
  String get aboutPlanFair =>
      'sebulan: cabutan undi, cabutan undi berwajaran, cabutan boleh disahkan, tiada perlumbaan, bot hanya satu penyertaan.';

  @override
  String get aboutPlanSeniority =>
      'sebulan: semua dalam Adil serta slot terjamin selepas kalah berulang kali dan sekatan bagi yang tidak hadir.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Kekananan menunggu: sesiapa yang kalah $after cabutan berturut-turut mendapat slot terjamin kali ini. Sehingga $share% slot diberi kepada yang menunggu paling lama, selebihnya melalui cabutan undi.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Anda telah menunggu $n pusingan.',
      one: 'Anda telah menunggu 1 pusingan.',
      zero: 'Anda belum pernah kalah cabutan.',
    );
    return '$_temp0 Selepas $after kali kalah berturut-turut, slot anda terjamin.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n daripada $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Anda layak untuk slot terjamin pusingan ini (sehingga $share% slot diberi kepada yang menunggu paling lama).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kekananan · menunggu $n pusingan',
      one: 'Kekananan · menunggu 1 pusingan',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Baris bertanda Kekananan disusun dahulu (paling banyak kalah dahulu), kemudian yang lain mengikut skor cabutan. Semakan juga mengira semula ini.';

  @override
  String get counterMarkNoShow => 'Tandakan tidak hadir';

  @override
  String get counterNoShowTitle => 'Tandakan tidak hadir?';

  @override
  String get counterNoShowBody =>
      'Gunakan ini hanya jika orang itu tidak datang. Dalam mod kekananan, mereka akan disekat daripada perkhidmatan ini selama 14 hari.';

  @override
  String get counterNoShowDone => 'Ditandakan tidak hadir';

  @override
  String get counterNoShowFailed => 'Tiada janji temu sepadan untuk ditandakan';
}
