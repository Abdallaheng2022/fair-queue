// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Antrean Adil';

  @override
  String get notConfigured =>
      'Build ini tidak memiliki alamat server.\nBuild ulang dengan SUPABASE_URL dan SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Disalin';

  @override
  String get retry => 'Coba lagi';

  @override
  String get cancel => 'Batal';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get language => 'Bahasa';

  @override
  String get systemLanguage => 'Bahasa perangkat';

  @override
  String get modeLottery => 'Undian';

  @override
  String get modeWeighted => 'Undian berbobot';

  @override
  String get modeFifo => 'Siapa cepat dia dapat';

  @override
  String get modeLotteryHelp =>
      'Semua orang mendaftar dalam satu periode, lalu undian yang bisa diverifikasi siapa pun. Waktu pendaftaran tidak berpengaruh.';

  @override
  String get modeWeightedHelp =>
      'Seperti undian, tetapi yang kalah di periode sebelumnya mendapat peluang lebih besar (hingga 5 kali).';

  @override
  String get modeFifoHelp =>
      'Yang mendaftar pertama mendapat slot pertama. Cocok jika slot cukup untuk semua orang.';

  @override
  String get errNotAllowed => 'Anda tidak memiliki izin untuk tindakan ini.';

  @override
  String get errWindowClosed => 'Periode pendaftaran sudah ditutup.';

  @override
  String get errWindowOpen =>
      'Layanan ini sudah memiliki periode yang terbuka. Jalankan undiannya terlebih dahulu.';

  @override
  String get errUserNotFound =>
      'Tidak ada pengguna dengan email ini. Mereka harus masuk ke aplikasi sekali terlebih dahulu.';

  @override
  String get errInvalidInput => 'Data tidak valid. Periksa isian.';

  @override
  String get errSignIn => 'Masuk terlebih dahulu.';

  @override
  String get errSlugTaken =>
      'Kode organisasi ini sudah dipakai. Pilih yang lain.';

  @override
  String get errSlugFormat =>
      'Kode: huruf Inggris kecil, angka, dan tanda hubung, 3 hingga 30 karakter.';

  @override
  String get errLogin => 'Email atau kata sandi salah.';

  @override
  String get errOffline => 'Tidak ada koneksi internet.';

  @override
  String errGeneric(String details) {
    return 'Terjadi kesalahan: $details';
  }

  @override
  String get modeSeniority => 'Undian dengan senioritas menunggu';

  @override
  String get modeSeniorityHelp =>
      'Undian, tetapi siapa pun yang kalah beberapa kali berturut-turut mendapat slot terjamin berikutnya. Tidak ada yang menunggu selamanya.';

  @override
  String get errPlanRequired =>
      'Mode alokasi ini tidak termasuk dalam paket organisasi Anda. Tingkatkan paket terlebih dahulu.';

  @override
  String get errNoShowPenalty =>
      'Anda tidak hadir pada janji terakhir, jadi Anda tidak dapat mendaftar layanan ini selama beberapa hari.';

  @override
  String get errIdRequired =>
      'Mode senioritas memerlukan kolom ID (mis. NIK) agar setiap orang dihitung sekali.';

  @override
  String get errPlanLimit =>
      'Anda telah mencapai batas paket Anda. Tingkatkan paket untuk menambah lagi.';

  @override
  String get plansNameBusiness => 'Bisnis';

  @override
  String get plansSuitsBusiness =>
      'Untuk pusat besar yang melayani ribuan pelanggan setiap bulan.';

  @override
  String plansMonthly(String n) {
    return 'Hingga $n pendaftaran per bulan';
  }

  @override
  String get plansMonthlyUnlimited => 'Pendaftaran tanpa batas';

  @override
  String get plansVolumeNote =>
      'Harga mengikuti ukuran Anda: saat pelanggan melebihi paket, Anda pindah ke paket berikutnya. Tidak ada pelanggan yang ditolak.';

  @override
  String usageOf(String used, String limit) {
    return 'Bulan ini: $used dari $limit pendaftaran';
  }

  @override
  String usageUnlimited(String used) {
    return 'Bulan ini: $used pendaftaran';
  }

  @override
  String get usageNear =>
      'Anda sudah memakai sebagian besar paket bulan ini. Tingkatkan paket agar tetap bisa membuka jendela.';

  @override
  String usageGrace(String date) {
    return 'Anda melewati batas paket. Pelanggan tetap bisa mendaftar, dan Anda bisa membuka jendela baru sampai $date. Setelah itu, tingkatkan paket.';
  }

  @override
  String get usageBlocked =>
      'Anda melewati batas paket. Tingkatkan paket untuk membuka jendela baru. Jendela yang terbuka dan janji temu tidak terpengaruh.';

  @override
  String get errStoreUnavailable =>
      'Google Play tidak tersedia di perangkat ini. Pasang atau perbarui Google Play, lalu coba lagi.';

  @override
  String get homeNavEntries => 'Janji';

  @override
  String get homeNavOrgs => 'Organisasi';

  @override
  String get homeNavAbout => 'Tentang';

  @override
  String get aboutDeleteAccount => 'Hapus akun saya';

  @override
  String get aboutDeleteTitle => 'Hapus akun Anda?';

  @override
  String get aboutDeleteBody =>
      'Akun dan pendaftaran Anda akan dihapus permanen, beserta organisasi yang adminnya hanya Anda. Ini tidak dapat dibatalkan.';

  @override
  String get authTagline =>
      'Janji temu tanpa berebut dan tanpa calo, untuk organisasi apa pun yang melayani pelanggan.';

  @override
  String get authConfirmSent =>
      'Kami mengirim tautan konfirmasi ke email Anda. Buka di ponsel ini dan aplikasi akan memasukkan Anda.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Email tidak valid';

  @override
  String get authPassword => 'Kata sandi';

  @override
  String authPasswordShort(int count) {
    return 'Minimal $count karakter';
  }

  @override
  String get authSignUp => 'Buat akun';

  @override
  String get authSignIn => 'Masuk';

  @override
  String get authHaveAccount => 'Sudah punya akun: masuk';

  @override
  String get authNoAccount => 'Belum punya akun: buat sekarang';

  @override
  String get homeTabExplore => 'Cari';

  @override
  String get homeTabEntries => 'Janji saya';

  @override
  String get homeTabOrgs => 'Organisasi saya';

  @override
  String get homeTabAbout => 'Tentang';

  @override
  String get homeExploreTitle => 'Cari organisasi';

  @override
  String get homeExploreHero =>
      'Halo! Masukkan kode organisasi untuk melihat layanannya dan mendaftar.';

  @override
  String get homeEnterCode => 'Masukkan kode organisasi';

  @override
  String get homeEnterCodeHelp =>
      'Organisasi memberi Anda kode seperti clinic-sami, atau kode QR untuk dipindai.';

  @override
  String get homeOpen => 'Buka';

  @override
  String get homeExploreNote =>
      'Aplikasi umum untuk organisasi apa pun, paling berguna saat permintaan melebihi slot yang tersedia. Detail di \"Tentang\".';

  @override
  String get homeEntriesHero =>
      'Semua janji temu yang Anda daftarkan beserta hasilnya.';

  @override
  String get homeEntriesEmpty => 'Anda belum mendaftar janji temu apa pun.';

  @override
  String get homeStatusCancelled => 'Dibatalkan';

  @override
  String homeStatusRegistered(String time) {
    return 'Terdaftar · undian $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Janji Anda: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Daftar tunggu · urutan Anda $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organisasi yang Anda kelola atau tempat Anda bekerja.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Staf';

  @override
  String get homeOrgsEmpty =>
      'Anda tidak mengelola organisasi apa pun. Jika Anda membuat janji temu untuk pelanggan, buat organisasi Anda.';

  @override
  String get homeCreateOrg => 'Buat organisasi baru';

  @override
  String get aboutHero =>
      'Janji temu yang adil: tanpa berebut, tanpa bot, tanpa calo.';

  @override
  String get aboutWhoTitle => 'Untuk siapa aplikasi ini?';

  @override
  String get aboutWhoBody =>
      'Organisasi apa pun yang membuat janji temu untuk pelanggan: klinik, universitas, pusat pelatihan, toko, kantor layanan, atau instansi pemerintah.';

  @override
  String get aboutWhereTitle => 'Di mana paling membantu?';

  @override
  String get aboutWhereBody =>
      'Saat permintaan melebihi slot yang tersedia, orang berebut di detik pertama, bot merebut slot, dan calo menjualnya kembali:';

  @override
  String get aboutWhereList =>
      '• Dokter yang penuh berbulan-bulan\n• Pendaftaran mata kuliah dengan kursi terbatas\n• Peluncuran produk terbatas\n• Layanan publik yang ramai';

  @override
  String get aboutWhenNotTitle => 'Kapan Anda tidak membutuhkannya?';

  @override
  String get aboutWhenNotBody =>
      'Jika slot Anda cukup untuk semua orang, aplikasi pemesanan biasa sudah cukup. Anda juga bisa memilih \"siapa cepat dia dapat\" di sini dan cara kerjanya seperti pemesanan biasa.';

  @override
  String get aboutHowTitle => 'Bagaimana cara kerjanya?';

  @override
  String get aboutHowBody =>
      '1. Organisasi membuka periode pendaftaran dan menerbitkan sidik jari dari angka rahasia sebelum pendaftaran dimulai.\n2. Setiap orang mendaftar sekali, kapan saja selama periode. Kecepatan tidak membantu.\n3. Setelah ditutup, undian dijalankan dan angka rahasia diungkap, sehingga siapa pun dapat mengulang perhitungan di ponselnya dan mendapat hasil yang sama.\n4. Janji temu milik pemiliknya dan tidak dapat dipindahkan. Jika dibatalkan, otomatis diberikan ke antrean berikutnya.';

  @override
  String get aboutFairTitle =>
      'Mengapa bukan siapa cepat dia dapat? Apakah undian adil?';

  @override
  String get aboutFairBody =>
      '• Saat slot lebih sedikit dari pendaftar, siapa cepat dia dapat menguntungkan bot, internet yang lebih cepat, dan calo yang merebut semua slot di detik pertama lalu menjualnya kembali.\n• Dalam undian, semua yang mendaftar sebelum batas waktu memiliki peluang yang persis sama. Mendaftar lebih awal tidak memberi keuntungan dan mendaftar belakangan tidak merugikan; batas waktunya publik.\n• Dalam mode berbobot, yang kalah sebelumnya mendapat peluang tambahan, hingga 5x.\n• Siapa pun dapat memverifikasi undian sendiri.\n• Jika slot cukup untuk semua orang, organisasi dapat memilih \"siapa cepat dia dapat\".';

  @override
  String get aboutSignOut => 'Keluar';

  @override
  String get orgTitle => 'Organisasi';

  @override
  String get orgNotFound => 'Tidak ada organisasi dengan kode ini.';

  @override
  String get orgYouAdmin => 'Anda mengelola organisasi ini';

  @override
  String get orgYouStaff => 'Anda bekerja di organisasi ini';

  @override
  String get orgManage => 'Kelola organisasi dan layanan';

  @override
  String get orgNoServices => 'Belum ada layanan.';

  @override
  String get orgNoWindow => 'Tidak ada periode pendaftaran saat ini';

  @override
  String orgDrawn(String slots) {
    return 'Undian selesai · $slots slot';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Pendaftaran dibuka hingga $time · $slots slot · $count terdaftar';
  }

  @override
  String get orgClosed => 'Pendaftaran berakhir · menunggu undian';

  @override
  String get orgOpen => 'Buka';

  @override
  String get orgClosedChip => 'Tutup';

  @override
  String get winTitle => 'Janji temu';

  @override
  String get winDrawn => 'Undian selesai';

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
      'Sidik jari angka rahasia, diterbitkan sebelum pendaftaran';

  @override
  String get winCloseAndAssign => 'Tutup pendaftaran dan bagikan slot';

  @override
  String get winCloseAndDraw => 'Tutup pendaftaran dan jalankan undian';

  @override
  String get winDrawConfirmTitle => 'Jalankan undian?';

  @override
  String get winDrawConfirmBody =>
      'Pendaftaran akan segera ditutup. Ini tidak dapat dibatalkan.';

  @override
  String get winDrawDone => 'Undian selesai';

  @override
  String get winCounterCheck => 'Pemeriksaan loket';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Akun ini atau $idLabel sudah terdaftar. Satu pendaftaran per orang.';
  }

  @override
  String get winIdentifier => 'identitas';

  @override
  String get winClosedNotRegistered =>
      'Pendaftaran ditutup. Anda tidak mendaftar di periode ini.';

  @override
  String get winRegisterOnce => 'Daftar sekali';

  @override
  String get winNoRush =>
      'Tidak perlu terburu-buru: yang pertama mendaftar sama dengan yang terakhir.';

  @override
  String get winFullName => 'Nama lengkap';

  @override
  String get winEnterName => 'Masukkan nama Anda';

  @override
  String get winIdentHelper =>
      'Disimpan sebagai sidik jari terenkripsi, bukan sebagai angka. Anda akan dimintai di loket.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Masukkan $idLabel';
  }

  @override
  String get winRegister => 'Daftar';

  @override
  String get winYouCancelled => 'Anda membatalkan pendaftaran di periode ini.';

  @override
  String get winCancelConfirmTitle => 'Batalkan pendaftaran?';

  @override
  String get winCancelLoseSlot =>
      'Slot Anda akan diberikan ke antrean berikutnya dan tidak dapat dikembalikan.';

  @override
  String get winCancelNoDraw => 'Anda tidak akan ikut undian.';

  @override
  String get winCancelled => 'Dibatalkan';

  @override
  String get winCancelMine => 'Batalkan pendaftaran saya';

  @override
  String get winYouAreRegistered => 'Anda terdaftar';

  @override
  String winDrawAfter(String time) {
    return 'Undian dijalankan setelah $time. Kembali lagi nanti untuk melihat hasilnya.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Anda punya $count peluang karena tidak menang di periode sebelumnya.',
      one: 'Anda punya 1 peluang',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Anda masuk daftar tunggu';

  @override
  String winWaitlistRank(int rank) {
    return 'Posisi Anda $rank. Jika ada yang di depan Anda membatalkan, slotnya otomatis pindah ke Anda.';
  }

  @override
  String get winYouGotSlot => 'Anda mendapat janji temu';

  @override
  String get winShowCode =>
      'Tunjukkan kode ini di loket. Kode ini tidak dapat dipindahkan ke orang lain.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Tunjukkan kode ini beserta $idLabel Anda di loket. Kode ini tidak dapat dipindahkan ke orang lain.';
  }

  @override
  String get winStatAttempts => 'Permintaan dikirim';

  @override
  String get winStatRegistered => 'Terdaftar';

  @override
  String get winStatRejected => 'Duplikat ditolak';

  @override
  String get winStatSlots => 'Slot tersedia';

  @override
  String get winBoardTitle => 'Hasil publik';

  @override
  String get winBoardHint =>
      'Tekan lama sebuah nama untuk membatalkan janjinya (mis. tidak hadir).';

  @override
  String get winBoardEmpty => 'Tidak ada yang mendaftar.';

  @override
  String get winStatusCancelled => 'Dibatalkan';

  @override
  String get winStatusWaitlist => 'Daftar tunggu';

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
    return 'Batalkan janji $name?';
  }

  @override
  String get winCancelEntryBody => 'Slot akan diberikan ke antrean berikutnya.';

  @override
  String get winVerifyBadCommit =>
      'Angka rahasia tidak cocok dengan sidik jari yang diterbitkan sebelum pendaftaran.';

  @override
  String get winVerifyOk =>
      'Angka rahasia cocok dengan sidik jari, dan urutan yang dihitung di ponsel Anda persis sama dengan yang diterbitkan.';

  @override
  String get winVerifyBadOrder =>
      'Angka rahasia benar, tetapi urutan yang diterbitkan tidak cocok dengan perhitungan!';

  @override
  String get winVerifyTitle => 'Jangan percaya siapa pun: verifikasi sendiri';

  @override
  String get winVerifyBody =>
      'Ini adalah angka rahasia yang diungkap setelah undian. Ponsel Anda menghitung urutannya tanpa bertanya ke server.';

  @override
  String get winVerifyButton => 'Hitung ulang di ponsel saya';

  @override
  String get counterTitle => 'Pemeriksaan loket';

  @override
  String get counterCode => 'Kode janji temu';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel yang ditunjukkan';
  }

  @override
  String get counterCheck => 'Periksa';

  @override
  String get counterValid => 'Janji temu valid';

  @override
  String get counterNoMatch =>
      'Tidak cocok: kode salah, dibatalkan, atau bukan milik orang ini.';

  @override
  String get adminNewOrg => 'Organisasi baru';

  @override
  String get adminNewOrgIntro =>
      'Aplikasi ini cocok untuk organisasi apa pun yang menjadwalkan janji temu. Paling membantu saat permintaan melebihi kapasitas Anda: undian mengakhiri aksi berebut, pemesanan oleh bot, dan penjualan ulang slot.';

  @override
  String get adminOrgDetails => 'Detail organisasi';

  @override
  String get adminOrgName => 'Nama organisasi';

  @override
  String get adminOrgNameHint => 'Klinik Dr. Sami';

  @override
  String get adminEnterName => 'Masukkan nama';

  @override
  String get adminShareCode => 'Kode berbagi';

  @override
  String get adminShareCodeHelper => 'Pelanggan mengetik kode ini';

  @override
  String get adminSlugInvalid =>
      'Huruf Inggris kecil, angka, dan tanda hubung (3–30)';

  @override
  String get adminShortDescOptional => 'Deskripsi singkat (opsional)';

  @override
  String get adminCreate => 'Buat';

  @override
  String get adminShareTitle => 'Bagikan organisasi Anda ke pelanggan';

  @override
  String get adminShareHint =>
      'Pelanggan mengetik kode ini di \"Cari organisasi\".';

  @override
  String get adminServices => 'Layanan';

  @override
  String get adminNoServices => 'Belum ada layanan';

  @override
  String get adminEdit => 'Ubah';

  @override
  String get adminOpenWindowTooltip => 'Buka periode pendaftaran';

  @override
  String get adminAddService => 'Tambah layanan';

  @override
  String get adminTeam => 'Tim';

  @override
  String get adminTeamHelp =>
      'Staf memeriksa janji temu di loket dan membatalkan yang tidak hadir. Admin mengelola semuanya. Orang tersebut harus masuk ke aplikasi sekali sebelum ditambahkan.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Staf';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Pelanggan';

  @override
  String get adminAdded => 'Ditambahkan';

  @override
  String get adminAdd => 'Tambah';

  @override
  String get adminNewService => 'Layanan baru';

  @override
  String get adminEditService => 'Ubah layanan';

  @override
  String get adminServiceDetails => 'Detail layanan';

  @override
  String get adminServiceName => 'Nama layanan';

  @override
  String get adminServiceNameHint => 'Kunjungan pertama';

  @override
  String get adminBranchOptional => 'Cabang atau lokasi (opsional)';

  @override
  String get adminDescOptional => 'Deskripsi (opsional)';

  @override
  String get adminAllocationMode => 'Cara pembagian slot';

  @override
  String get adminPreventDuplicates => 'Cegah pendaftaran ganda';

  @override
  String get adminPreventDuplicatesHelp =>
      'Selalu: satu pendaftaran per akun. Anda juga bisa mewajibkan nomor yang diperiksa di loket, agar satu orang tidak mendaftar dengan beberapa akun.';

  @override
  String get adminRequireId => 'Minta nomor identitas pelanggan';

  @override
  String get adminFieldName => 'Nama isian';

  @override
  String get adminFieldNameHint => 'Nomor KTP, nomor berkas, nomor mahasiswa…';

  @override
  String get adminEnterFieldName => 'Masukkan nama isian';

  @override
  String get adminSave => 'Simpan';

  @override
  String get adminSaved => 'Tersimpan';

  @override
  String adminWindowTitle(String name) {
    return 'Periode: $name';
  }

  @override
  String get adminWhenCloses => 'Kapan pendaftaran ditutup?';

  @override
  String get adminFifoCloseHint =>
      'Anda juga bisa membagikan slot lebih awal dari halaman periode.';

  @override
  String get adminLotteryCloseHint =>
      'Lalu tekan \"Jalankan undian\" di halaman periode. Anda juga bisa menjalankannya lebih awal.';

  @override
  String get adminSlotsToHandOut => 'Slot yang dibagikan';

  @override
  String adminFromDay(String date) {
    return 'Dari $date';
  }

  @override
  String get adminDaysCount => 'Jumlah hari';

  @override
  String adminFromTime(String time) {
    return 'Dari $time';
  }

  @override
  String adminToTime(String time) {
    return 'Hingga $time';
  }

  @override
  String get adminSlotLength => 'Durasi slot';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total: $count slot',
      one: 'Total: 1 slot',
      zero: 'Tidak ada slot',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Slot pertama harus setelah pendaftaran ditutup.';

  @override
  String adminMaxSlots(int max) {
    return 'Maksimal $max slot per periode.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count lagi';
  }

  @override
  String get adminRegistrationOpened => 'Pendaftaran dibuka';

  @override
  String get adminOpenAndPublish =>
      'Buka pendaftaran dan terbitkan sidik jari angka rahasia';

  @override
  String get plansNameFree => 'Gratis';

  @override
  String get plansNameFair => 'Adil';

  @override
  String get plansNameSeniority => 'Senioritas';

  @override
  String get plansTitle => 'Paket & harga';

  @override
  String get plansHero =>
      'Organisasi yang membayar paket. Pelanggan selalu mendaftar gratis.';

  @override
  String plansCurrentIs(String plan) {
    return 'Paket saat ini: $plan';
  }

  @override
  String get plansCurrent => 'Paket saat ini';

  @override
  String get plansUpgrade => 'Tingkatkan';

  @override
  String get plansChoose => 'Pilih';

  @override
  String plansUpgraded(String plan) {
    return 'Organisasi Anda sekarang memakai paket $plan';
  }

  @override
  String get plansFreePrice => 'Gratis';

  @override
  String plansPerMonth(String price) {
    return '$price / bulan';
  }

  @override
  String get plansSuitsFree =>
      'Untuk tempat yang permintaannya jarang melebihi slot: siapa cepat dia dapat.';

  @override
  String get plansSuitsFair =>
      'Untuk tempat ramai tempat orang berebut slot: undian yang adil dan dapat diperiksa mengakhiri perebutan dan bot.';

  @override
  String get plansSuitsSeniority =>
      'Untuk slot langka yang sebagian orang terus kalah: yang menunggu paling lama mendapat giliran terjamin.';

  @override
  String get plansFeatFifo => 'Siapa cepat dia dapat';

  @override
  String get plansFeatOneEntry => 'Satu pendaftaran per ID';

  @override
  String get plansFeatSlotOwner =>
      'Slot terikat pada pemiliknya, diperiksa di loket';

  @override
  String get plansFeatReassign => 'Slot yang dibatalkan dialihkan otomatis';

  @override
  String get plansFeatLottery =>
      'Undian: tidak ada perebutan di detik pembukaan';

  @override
  String get plansFeatWeighted =>
      'Undian berbobot (kelompok prioritas mendapat peluang lebih besar)';

  @override
  String get plansFeatVerifiable =>
      'Undian terverifikasi yang dapat diperiksa siapa saja';

  @override
  String get plansFeatNoSprint => 'Tidak ada adu cepat saat pendaftaran dibuka';

  @override
  String get plansFeatBots =>
      'Bot hanya mendapat satu pendaftaran, seperti semua orang';

  @override
  String get plansFeatSeniority =>
      'Undian dengan senioritas menunggu: setelah N kali kalah berturut-turut, slot terjamin';

  @override
  String get plansFeatNoShow => 'Yang tidak hadir diblokir 14 hari';

  @override
  String get plansCompareTitle => 'Perbandingan yang adil';

  @override
  String get plansRowPrice => 'Pendaftaran gratis untuk pelanggan';

  @override
  String get plansRowOneEntry => 'Satu pendaftaran per orang';

  @override
  String get plansRowNoRace => 'Tidak ada perebutan di detik pertama';

  @override
  String get plansRowBots => 'Bot tidak punya keunggulan';

  @override
  String get plansRowVerifiable => 'Hasil dapat diverifikasi';

  @override
  String get plansRowPriority => 'Menghargai yang sudah menunggu';

  @override
  String get plansRowLosers => 'Slot terjamin setelah kalah berulang kali';

  @override
  String get plansRowNoShow => 'Sanksi bagi yang tidak hadir';

  @override
  String get plansCompareLegend =>
      '✓ termasuk · ◐ sebagian (undian berbobot memberi peluang lebih besar, bukan jaminan) · ✗ tidak termasuk';

  @override
  String get plansNote =>
      'Pelanggan selalu mendaftar gratis. Langganan diperpanjang setiap bulan melalui Google Play dan dapat dibatalkan kapan saja.';

  @override
  String get plansTestMode => 'Mode uji: tanpa pembayaran sungguhan';

  @override
  String get adminPlanTitle => 'Paket';

  @override
  String get adminPlanHelp =>
      'Paket Anda menentukan mode alokasi yang dapat dipakai layanan Anda.';

  @override
  String get adminPlansButton => 'Paket & harga';

  @override
  String adminNeedsPlan(String plan) {
    return 'perlu $plan';
  }

  @override
  String get adminSeniorTitle => 'Senioritas menunggu';

  @override
  String get adminSeniorAfter => 'Kekalahan sebelum slot terjamin';

  @override
  String get adminSeniorAfterHelp =>
      'Siapa pun yang kalah sebanyak ini berturut-turut mendapat slot lebih dulu (2–10).';

  @override
  String get adminSeniorShare => 'Maks. % slot yang dijamin';

  @override
  String get adminSeniorShareHelp => 'Sisanya diundi seperti biasa (10–100).';

  @override
  String get adminSeniorDays => 'Hari sebelum kekalahan kedaluwarsa';

  @override
  String get adminSeniorDaysHelp =>
      'Kekalahan yang lebih lama tidak dihitung lagi (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Orang yang melewatkan slotnya diblokir 14 hari; petugas menandai ketidakhadiran di loket.';

  @override
  String get adminSeniorNeedsId =>
      'Wajib untuk senioritas, agar kekalahan mengikuti orangnya.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Masukkan bilangan bulat dari $min sampai $max';
  }

  @override
  String get aboutPlansTitle => 'Paket';

  @override
  String get aboutPlansBody =>
      'Organisasi memilih paket; pelanggan selalu mendaftar gratis.';

  @override
  String get aboutPlanFree => 'siapa cepat dia dapat.';

  @override
  String get aboutPlanFair =>
      'per bulan: undian, undian berbobot, undian terverifikasi, tanpa perebutan, bot hanya satu pendaftaran.';

  @override
  String get aboutPlanSeniority =>
      'per bulan: semua fitur Adil ditambah slot terjamin setelah kalah berulang kali dan blokir bagi yang tidak hadir.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Senioritas menunggu: siapa pun yang kalah $after undian berturut-turut mendapat slot terjamin kali ini. Hingga $share% slot diberikan kepada yang menunggu paling lama, sisanya diundi.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Anda sudah menunggu $n putaran.',
      one: 'Anda sudah menunggu 1 putaran.',
      zero: 'Anda belum pernah kalah undian.',
    );
    return '$_temp0 Setelah $after kali kalah berturut-turut, slot Anda terjamin.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n dari $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Anda memenuhi syarat slot terjamin putaran ini (hingga $share% slot diberikan kepada yang menunggu paling lama).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Senioritas · menunggu $n putaran',
      one: 'Senioritas · menunggu 1 putaran',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Baris bertanda Senioritas diurutkan lebih dulu (paling banyak kalah lebih dulu), lalu yang lain menurut skor undian. Pemeriksaan juga menghitung ulang ini.';

  @override
  String get counterMarkNoShow => 'Tandai tidak hadir';

  @override
  String get counterNoShowTitle => 'Tandai tidak hadir?';

  @override
  String get counterNoShowBody =>
      'Gunakan ini hanya jika orang tersebut tidak datang. Dalam mode senioritas, ia akan diblokir dari layanan ini selama 14 hari.';

  @override
  String get counterNoShowDone => 'Ditandai tidak hadir';

  @override
  String get counterNoShowFailed => 'Tidak ada janji yang cocok untuk ditandai';
}
