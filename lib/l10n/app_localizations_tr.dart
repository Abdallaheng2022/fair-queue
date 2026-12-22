// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Adil Sıra';

  @override
  String get notConfigured =>
      'Bu sürümde sunucu adresi yok.\nSUPABASE_URL ve SUPABASE_ANON_KEY ile yeniden derleyin.';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get cancel => 'İptal';

  @override
  String get confirm => 'Onayla';

  @override
  String get language => 'Dil';

  @override
  String get systemLanguage => 'Cihaz dili';

  @override
  String get modeLottery => 'Kura';

  @override
  String get modeWeighted => 'Ağırlıklı kura';

  @override
  String get modeFifo => 'İlk gelen alır';

  @override
  String get modeLotteryHelp =>
      'Herkes belirli bir süre içinde kaydolur, ardından herkesin doğrulayabileceği bir kura çekilir. Kayıt zamanı önemli değildir.';

  @override
  String get modeWeightedHelp =>
      'Kura gibi, ama önceki dönemlerde kaybedenlerin şansı daha yüksektir (5 katına kadar).';

  @override
  String get modeFifoHelp =>
      'İlk kaydolan ilk randevuyu alır. Herkese yetecek kadar randevu varsa uygundur.';

  @override
  String get errNotAllowed => 'Bu işlem için yetkiniz yok.';

  @override
  String get errWindowClosed => 'Kayıt dönemi kapandı.';

  @override
  String get errWindowOpen =>
      'Bu hizmetin zaten açık bir dönemi var. Önce kurasını çekin.';

  @override
  String get errUserNotFound =>
      'Bu e-postaya sahip kullanıcı yok. Önce uygulamaya bir kez giriş yapmalı.';

  @override
  String get errInvalidInput => 'Geçersiz veri. Alanları kontrol edin.';

  @override
  String get errSignIn => 'Önce giriş yapın.';

  @override
  String get errSlugTaken => 'Bu kurum kodu alınmış. Başka bir kod seçin.';

  @override
  String get errSlugFormat =>
      'Kod: küçük İngilizce harfler, rakamlar ve tire, 3 ile 30 karakter.';

  @override
  String get errLogin => 'E-posta veya şifre hatalı.';

  @override
  String get errOffline => 'İnternet bağlantısı yok.';

  @override
  String errGeneric(String details) {
    return 'Bir hata oluştu: $details';
  }

  @override
  String get modeSeniority => 'Bekleme kıdemli kura';

  @override
  String get modeSeniorityHelp =>
      'Bir kura, ama üst üste birkaç kez kaybeden bir sonraki sefere garantili randevu alır. Kimse sonsuza kadar beklemez.';

  @override
  String get errPlanRequired =>
      'Bu dağıtım modu kurumunuzun planında yok. Önce planı yükseltin.';

  @override
  String get errNoShowPenalty =>
      'Son randevunuza gelmediniz, bu yüzden birkaç gün bu hizmete kayıt olamazsınız.';

  @override
  String get errIdRequired =>
      'Kıdem modu, her kişinin bir kez sayılması için bir kimlik alanı (ör. T.C. kimlik no) gerektirir.';

  @override
  String get errPlanLimit =>
      'Planınızın sınırına ulaştınız. Daha fazlası için planı yükseltin.';

  @override
  String get plansNameBusiness => 'Kurumsal';

  @override
  String get plansSuitsBusiness =>
      'Her ay binlerce müşteriye hizmet veren büyük merkezler için.';

  @override
  String plansMonthly(String n) {
    return 'Ayda $n kayda kadar';
  }

  @override
  String get plansMonthlyUnlimited => 'Sınırsız kayıt';

  @override
  String get plansVolumeNote =>
      'Fiyat büyüklüğünüze göre değişir: müşterileriniz planınızı aşınca bir sonrakine geçersiniz. Hiçbir müşteri geri çevrilmez.';

  @override
  String usageOf(String used, String limit) {
    return 'Bu ay: $used / $limit kayıt';
  }

  @override
  String usageUnlimited(String used) {
    return 'Bu ay: $used kayıt';
  }

  @override
  String get usageNear =>
      'Bu ay planınızın çoğunu kullandınız. Pencere açmaya devam etmek için planı yükseltin.';

  @override
  String usageGrace(String date) {
    return 'Plan sınırını aştınız. Müşteriler yine kayıt olabilir; $date tarihine kadar yeni pencere açabilirsiniz. Sonra planı yükseltin.';
  }

  @override
  String get usageBlocked =>
      'Plan sınırını aştınız. Yeni pencere açmak için planı yükseltin. Açık pencereler ve randevular etkilenmez.';

  @override
  String get errStoreUnavailable =>
      'Bu cihazda Google Play kullanılamıyor. Google Play\'i yükleyin veya güncelleyin, sonra tekrar deneyin.';

  @override
  String get homeNavEntries => 'Randevular';

  @override
  String get homeNavOrgs => 'Kurumlar';

  @override
  String get homeNavAbout => 'Hakkında';

  @override
  String get aboutDeleteAccount => 'Hesabımı sil';

  @override
  String get aboutDeleteTitle => 'Hesabınız silinsin mi?';

  @override
  String get aboutDeleteBody =>
      'Hesabınız ve kayıtlarınız, tek yöneticisi olduğunuz kurumlarla birlikte kalıcı olarak silinir. Bu işlem geri alınamaz.';

  @override
  String get authTagline =>
      'Müşteri randevusu veren her kurum için yarışsız ve aracısız randevular.';

  @override
  String get authConfirmSent =>
      'E-postanıza bir onay bağlantısı gönderdik. Bu telefonda açın, uygulama sizi giriş yaptıracak.';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authEmailInvalid => 'Geçersiz e-posta';

  @override
  String get authPassword => 'Şifre';

  @override
  String authPasswordShort(int count) {
    return 'En az $count karakter';
  }

  @override
  String get authSignUp => 'Hesap oluştur';

  @override
  String get authSignIn => 'Giriş yap';

  @override
  String get authHaveAccount => 'Hesabım var: giriş yap';

  @override
  String get authNoAccount => 'Hesabım yok: oluştur';

  @override
  String get homeTabExplore => 'Bul';

  @override
  String get homeTabEntries => 'Randevularım';

  @override
  String get homeTabOrgs => 'Kurumlarım';

  @override
  String get homeTabAbout => 'Hakkında';

  @override
  String get homeExploreTitle => 'Kurum bul';

  @override
  String get homeExploreHero =>
      'Merhaba! Hizmetlerini görmek ve kaydolmak için bir kurumun kodunu girin.';

  @override
  String get homeEnterCode => 'Kurum kodunu girin';

  @override
  String get homeEnterCodeHelp =>
      'Kurum size clinic-sami gibi bir kod veya taranacak bir QR kod verir.';

  @override
  String get homeOpen => 'Aç';

  @override
  String get homeExploreNote =>
      'Her kurum için genel bir uygulama; en çok talep mevcut randevuları aştığında işe yarar. Ayrıntılar \"Hakkında\" bölümünde.';

  @override
  String get homeEntriesHero => 'Kaydolduğunuz tüm randevular ve sonuçları.';

  @override
  String get homeEntriesEmpty => 'Henüz hiçbir randevuya kaydolmadınız.';

  @override
  String get homeStatusCancelled => 'İptal edildi';

  @override
  String homeStatusRegistered(String time) {
    return 'Kayıtlı · kura $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Randevunuz: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Bekleme listesi · sıranız $rank';
  }

  @override
  String get homeOrgsHero => 'Yönettiğiniz veya çalıştığınız kurumlar.';

  @override
  String get homeRoleAdmin => 'Yönetici';

  @override
  String get homeRoleStaff => 'Personel';

  @override
  String get homeOrgsEmpty =>
      'Yönettiğiniz bir kurum yok. Müşterilere randevu veriyorsanız kendi kurumunuzu oluşturun.';

  @override
  String get homeCreateOrg => 'Yeni kurum oluştur';

  @override
  String get aboutHero => 'Adil randevular: yarış yok, bot yok, aracı yok.';

  @override
  String get aboutWhoTitle => 'Bu uygulama kimler için?';

  @override
  String get aboutWhoBody =>
      'Müşterilere randevu veren her kurum: klinik, üniversite, eğitim merkezi, mağaza, hizmet ofisi veya kamu kurumu.';

  @override
  String get aboutWhereTitle => 'En çok nerede işe yarar?';

  @override
  String get aboutWhereBody =>
      'Talep mevcut randevuları aştığında insanlar ilk saniyede yarışır, botlar randevuları kapar ve aracılar onları yeniden satar:';

  @override
  String get aboutWhereList =>
      '• Aylarca dolu bir doktor\n• Kontenjanı sınırlı ders kaydı\n• Sınırlı sayıda ürün satışı\n• Kalabalık bir kamu hizmeti';

  @override
  String get aboutWhenNotTitle => 'Ne zaman gerekmez?';

  @override
  String get aboutWhenNotBody =>
      'Randevularınız herkese yetiyorsa herhangi bir randevu uygulaması yeterlidir. Burada \"İlk gelen alır\" seçeneğini de seçebilirsiniz; normal randevu gibi çalışır.';

  @override
  String get aboutHowTitle => 'Nasıl çalışır?';

  @override
  String get aboutHowBody =>
      '1. Kurum bir kayıt dönemi açar ve kayıt başlamadan önce gizli bir sayının parmak izini yayınlar.\n2. Herkes dönem içinde istediği zaman bir kez kaydolur. Hız avantaj sağlamaz.\n3. Kapanıştan sonra kura çekilir ve gizli sayı açıklanır; herkes hesabı kendi telefonunda tekrarlayıp aynı sonucu alabilir.\n4. Randevu sahibine aittir ve devredilemez. İptal edilirse otomatik olarak sıradaki kişiye geçer.';

  @override
  String get aboutFairTitle => 'Neden ilk gelen alır değil? Kura adil mi?';

  @override
  String get aboutFairBody =>
      '• Randevu sayısı başvurudan az olduğunda ilk gelen alır yöntemi botları, hızlı interneti ve ilk saniyede tüm randevuları kapıp yeniden satan aracıları ödüllendirir.\n• Kurada son tarihten önce kaydolan herkesin şansı tamamen eşittir. Erken kaydolmak bir şey kazandırmaz, geç kaydolmak bir şey kaybettirmez; son tarih herkese açıktır.\n• Ağırlıklı modda daha önce kaybedenler 5 katına kadar ek şans alır.\n• Herkes kurayı kendisi doğrulayabilir.\n• Herkese yetecek randevu varsa kurum \"İlk gelen alır\" seçeneğini seçebilir.';

  @override
  String get aboutSignOut => 'Çıkış yap';

  @override
  String get orgTitle => 'Kurum';

  @override
  String get orgNotFound => 'Bu koda sahip kurum yok.';

  @override
  String get orgYouAdmin => 'Bu kurumu siz yönetiyorsunuz';

  @override
  String get orgYouStaff => 'Bu kurumda çalışıyorsunuz';

  @override
  String get orgManage => 'Kurumu ve hizmetleri yönet';

  @override
  String get orgNoServices => 'Henüz hizmet yok.';

  @override
  String get orgNoWindow => 'Şu anda kayıt dönemi yok';

  @override
  String orgDrawn(String slots) {
    return 'Kura çekildi · $slots randevu';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Kayıt $time tarihine kadar açık · $slots randevu · $count kayıtlı';
  }

  @override
  String get orgClosed => 'Kayıt sona erdi · kura bekleniyor';

  @override
  String get orgOpen => 'Açık';

  @override
  String get orgClosedChip => 'Kapalı';

  @override
  String get winTitle => 'Randevular';

  @override
  String get winDrawn => 'Kura çekildi';

  @override
  String get winOpen => 'Kayıt açık';

  @override
  String get winClosed => 'Kayıt kapalı';

  @override
  String winClosesAt(String time) {
    return 'Kayıt kapanışı: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Kayıt kapandı: $time';
  }

  @override
  String get winCommitLabel =>
      'Gizli sayının kayıttan önce yayınlanan parmak izi';

  @override
  String get winCloseAndAssign => 'Kaydı kapat ve randevuları dağıt';

  @override
  String get winCloseAndDraw => 'Kaydı kapat ve kurayı çek';

  @override
  String get winDrawConfirmTitle => 'Kura çekilsin mi?';

  @override
  String get winDrawConfirmBody =>
      'Kayıt hemen kapanacak. Bu işlem geri alınamaz.';

  @override
  String get winDrawDone => 'Kura tamamlandı';

  @override
  String get winCounterCheck => 'Gişe kontrolü';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Bu hesap veya $idLabel zaten kayıtlı. Kişi başı bir kayıt.';
  }

  @override
  String get winIdentifier => 'kimlik bilgisi';

  @override
  String get winClosedNotRegistered =>
      'Kayıt kapandı. Bu döneme kaydolmadınız.';

  @override
  String get winRegisterOnce => 'Bir kez kaydolun';

  @override
  String get winNoRush =>
      'Acele etmeyin: ilk kaydolan ile son kaydolan eşittir.';

  @override
  String get winFullName => 'Ad soyad';

  @override
  String get winEnterName => 'Adınızı girin';

  @override
  String get winIdentHelper =>
      'Numara olarak değil, şifreli bir parmak izi olarak saklanır. Gişede sizden istenecektir.';

  @override
  String winEnterIdent(String idLabel) {
    return '$idLabel girin';
  }

  @override
  String get winRegister => 'Kaydol';

  @override
  String get winYouCancelled => 'Bu dönemdeki kaydınızı iptal ettiniz.';

  @override
  String get winCancelConfirmTitle => 'Kayıt iptal edilsin mi?';

  @override
  String get winCancelLoseSlot =>
      'Randevunuz sıradaki kişiye geçecek ve geri alınamaz.';

  @override
  String get winCancelNoDraw => 'Kuraya katılmayacaksınız.';

  @override
  String get winCancelled => 'İptal edildi';

  @override
  String get winCancelMine => 'Kaydımı iptal et';

  @override
  String get winYouAreRegistered => 'Kaydınız alındı';

  @override
  String winDrawAfter(String time) {
    return 'Kura $time sonrasında çekilecek. Sonucunuzu görmek için o zaman tekrar bakın.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Önceki dönemlerde kazanamadığınız için $count şansınız var.',
      one: '1 şansınız var',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Bekleme listesindesiniz';

  @override
  String winWaitlistRank(int rank) {
    return 'Sıranız $rank. Önünüzdeki biri iptal ederse randevusu otomatik olarak size geçer.';
  }

  @override
  String get winYouGotSlot => 'Randevunuz var';

  @override
  String get winShowCode => 'Bu kodu gişede gösterin. Başkasına devredilemez.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Bu kodu $idLabel ile birlikte gişede gösterin. Başkasına devredilemez.';
  }

  @override
  String get winStatAttempts => 'Gönderilen istek';

  @override
  String get winStatRegistered => 'Kayıtlı';

  @override
  String get winStatRejected => 'Reddedilen tekrarlar';

  @override
  String get winStatSlots => 'Mevcut randevu';

  @override
  String get winBoardTitle => 'Herkese açık sonuç';

  @override
  String get winBoardHint =>
      'Randevusunu iptal etmek için bir isme uzun basın (ör. gelmeyen).';

  @override
  String get winBoardEmpty => 'Kimse kaydolmadı.';

  @override
  String get winStatusCancelled => 'İptal edildi';

  @override
  String get winStatusWaitlist => 'Bekleme listesi';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şans',
      one: '1 şans',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Siz';

  @override
  String winCancelEntryTitle(String name) {
    return '$name adlı kişinin randevusu iptal edilsin mi?';
  }

  @override
  String get winCancelEntryBody => 'Sıradaki kişiye geçecek.';

  @override
  String get winVerifyBadCommit =>
      'Gizli sayı, kayıttan önce yayınlanan parmak iziyle eşleşmiyor.';

  @override
  String get winVerifyOk =>
      'Gizli sayı parmak iziyle eşleşiyor ve telefonunuzda hesaplanan sıra yayınlanan sırayla birebir aynı.';

  @override
  String get winVerifyBadOrder =>
      'Gizli sayı doğru, ancak yayınlanan sıra hesaplamayla eşleşmiyor!';

  @override
  String get winVerifyTitle => 'Kimseye güvenmeyin: kendiniz doğrulayın';

  @override
  String get winVerifyBody =>
      'Bu, kuradan sonra açıklanan gizli sayıdır. Telefonunuz sırayı sunucuya sormadan bundan hesaplar.';

  @override
  String get winVerifyButton => 'Telefonumda yeniden hesapla';

  @override
  String get counterTitle => 'Gişe kontrolü';

  @override
  String get counterCode => 'Randevu kodu';

  @override
  String counterShownIdent(String idLabel) {
    return 'Gösterilen $idLabel';
  }

  @override
  String get counterCheck => 'Kontrol et';

  @override
  String get counterValid => 'Geçerli randevu';

  @override
  String get counterNoMatch =>
      'Eşleşme yok: kod yanlış, iptal edilmiş veya bu kişiye ait değil.';

  @override
  String get adminNewOrg => 'Yeni kurum';

  @override
  String get adminNewOrgIntro =>
      'Uygulama randevu planlayan her kurum için çalışır. En çok randevularınıza olan talep karşılayabileceğinizden fazla olduğunda işe yarar: kura yarışı, bot rezervasyonlarını ve randevu karaborsasını bitirir.';

  @override
  String get adminOrgDetails => 'Kurum bilgileri';

  @override
  String get adminOrgName => 'Kurum adı';

  @override
  String get adminOrgNameHint => 'Dr. Sami Kliniği';

  @override
  String get adminEnterName => 'Adı girin';

  @override
  String get adminShareCode => 'Paylaşım kodu';

  @override
  String get adminShareCodeHelper => 'Müşteriler bu kodu yazar';

  @override
  String get adminSlugInvalid =>
      'Küçük İngilizce harfler, rakamlar ve tire (3–30)';

  @override
  String get adminShortDescOptional => 'Kısa açıklama (isteğe bağlı)';

  @override
  String get adminCreate => 'Oluştur';

  @override
  String get adminShareTitle => 'Kurumunuzu müşterilerle paylaşın';

  @override
  String get adminShareHint =>
      'Müşteriler bu kodu \"Kurum bul\" bölümüne yazar.';

  @override
  String get adminServices => 'Hizmetler';

  @override
  String get adminNoServices => 'Henüz hizmet yok';

  @override
  String get adminEdit => 'Düzenle';

  @override
  String get adminOpenWindowTooltip => 'Kayıt dönemi aç';

  @override
  String get adminAddService => 'Hizmet ekle';

  @override
  String get adminTeam => 'Ekip';

  @override
  String get adminTeamHelp =>
      'Personel gişede randevuları kontrol eder ve gelmeyenleri iptal eder. Yöneticiler her şeyi yönetir. Kişi eklenmeden önce uygulamaya bir kez giriş yapmalıdır.';

  @override
  String get adminEmail => 'E-posta';

  @override
  String get adminRoleStaff => 'Personel';

  @override
  String get adminRoleAdmin => 'Yönetici';

  @override
  String get adminRoleCustomer => 'Müşteri';

  @override
  String get adminAdded => 'Eklendi';

  @override
  String get adminAdd => 'Ekle';

  @override
  String get adminNewService => 'Yeni hizmet';

  @override
  String get adminEditService => 'Hizmeti düzenle';

  @override
  String get adminServiceDetails => 'Hizmet bilgileri';

  @override
  String get adminServiceName => 'Hizmet adı';

  @override
  String get adminServiceNameHint => 'İlk muayene';

  @override
  String get adminBranchOptional => 'Şube veya konum (isteğe bağlı)';

  @override
  String get adminDescOptional => 'Açıklama (isteğe bağlı)';

  @override
  String get adminAllocationMode => 'Randevular nasıl dağıtılır';

  @override
  String get adminPreventDuplicates => 'Mükerrer kaydı engelle';

  @override
  String get adminPreventDuplicatesHelp =>
      'Her zaman: hesap başına bir kayıt. Ayrıca gişede kontrol edilen bir numara isteyebilirsiniz; böylece bir kişi birden fazla hesapla kaydolamaz.';

  @override
  String get adminRequireId => 'Müşteriden kimlik numarası iste';

  @override
  String get adminFieldName => 'Alan adı';

  @override
  String get adminFieldNameHint => 'Kimlik no, dosya no, öğrenci no…';

  @override
  String get adminEnterFieldName => 'Alan adını girin';

  @override
  String get adminSave => 'Kaydet';

  @override
  String get adminSaved => 'Kaydedildi';

  @override
  String adminWindowTitle(String name) {
    return 'Dönem: $name';
  }

  @override
  String get adminWhenCloses => 'Kayıt ne zaman kapanıyor?';

  @override
  String get adminFifoCloseHint =>
      'Randevuları dönem sayfasından daha erken de dağıtabilirsiniz.';

  @override
  String get adminLotteryCloseHint =>
      'Ardından dönem sayfasında \"Kurayı çek\" düğmesine basın. Daha erken de çekebilirsiniz.';

  @override
  String get adminSlotsToHandOut => 'Dağıtılacak randevular';

  @override
  String adminFromDay(String date) {
    return '$date tarihinden';
  }

  @override
  String get adminDaysCount => 'Gün sayısı';

  @override
  String adminFromTime(String time) {
    return 'Başlangıç $time';
  }

  @override
  String adminToTime(String time) {
    return 'Bitiş $time';
  }

  @override
  String get adminSlotLength => 'Randevu süresi';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toplam: $count randevu',
      one: 'Toplam: 1 randevu',
      zero: 'Randevu yok',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'İlk randevu kayıt kapandıktan sonra olmalıdır.';

  @override
  String adminMaxSlots(int max) {
    return 'Dönem başına en fazla $max randevu.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count daha';
  }

  @override
  String get adminRegistrationOpened => 'Kayıt açıldı';

  @override
  String get adminOpenAndPublish =>
      'Kaydı aç ve gizli sayının parmak izini yayınla';

  @override
  String get plansNameFree => 'Ücretsiz';

  @override
  String get plansNameFair => 'Adil';

  @override
  String get plansNameSeniority => 'Kıdem';

  @override
  String get plansTitle => 'Planlar ve fiyatlar';

  @override
  String get plansHero =>
      'Planın ücretini kurum öder. Müşteriler her zaman ücretsiz kayıt olur.';

  @override
  String plansCurrentIs(String plan) {
    return 'Mevcut plan: $plan';
  }

  @override
  String get plansCurrent => 'Mevcut plan';

  @override
  String get plansUpgrade => 'Yükselt';

  @override
  String get plansChoose => 'Seç';

  @override
  String plansUpgraded(String plan) {
    return 'Kurumunuz artık $plan planında';
  }

  @override
  String get plansFreePrice => 'Ücretsiz';

  @override
  String plansPerMonth(String price) {
    return '$price / ay';
  }

  @override
  String get plansSuitsFree =>
      'Talebin randevuları nadiren aştığı yerler için: ilk gelen alır.';

  @override
  String get plansSuitsFair =>
      'İnsanların randevu için yarıştığı yoğun yerler için: adil, doğrulanabilir bir kura yarışı ve botları bitirir.';

  @override
  String get plansSuitsSeniority =>
      'Bazı kişilerin sürekli kaybettiği kıt randevular için: en uzun bekleyenler garantili sıra alır.';

  @override
  String get plansFeatFifo => 'İlk gelen alır';

  @override
  String get plansFeatOneEntry => 'Kimlik başına bir kayıt';

  @override
  String get plansFeatSlotOwner =>
      'Randevu sahibine bağlı, gişede kontrol edilir';

  @override
  String get plansFeatReassign =>
      'İptal edilen randevular otomatik yeniden atanır';

  @override
  String get plansFeatLottery => 'Kura: açılış saniyesinde yarış yok';

  @override
  String get plansFeatWeighted =>
      'Ağırlıklı kura (öncelikli gruplar daha fazla şans alır)';

  @override
  String get plansFeatVerifiable =>
      'Herkesin kontrol edebileceği doğrulanabilir çekiliş';

  @override
  String get plansFeatNoSprint => 'Kaydın açıldığı saniyede koşuşturma yok';

  @override
  String get plansFeatBots => 'Botlar da herkes gibi yalnızca bir kayıt alır';

  @override
  String get plansFeatSeniority =>
      'Bekleme kıdemli kura: üst üste N kayıptan sonra garantili randevu';

  @override
  String get plansFeatNoShow => 'Gelmeyenler 14 gün engellenir';

  @override
  String get plansCompareTitle => 'Adil karşılaştırma';

  @override
  String get plansRowPrice => 'Müşteriler için ücretsiz kayıt';

  @override
  String get plansRowOneEntry => 'Kişi başına bir kayıt';

  @override
  String get plansRowNoRace => 'İlk saniye için yarış yok';

  @override
  String get plansRowBots => 'Botların avantajı yok';

  @override
  String get plansRowVerifiable => 'Sonuç doğrulanabilir';

  @override
  String get plansRowPriority => 'Bekleyenleri ödüllendirir';

  @override
  String get plansRowLosers =>
      'Tekrarlanan kayıplardan sonra garantili randevu';

  @override
  String get plansRowNoShow => 'Gelmeyenlere ceza';

  @override
  String get plansCompareLegend =>
      '✓ dahil · ◐ kısmen (ağırlıklı kura daha fazla şans verir, garanti vermez) · ✗ dahil değil';

  @override
  String get plansNote =>
      'Müşteriler her zaman ücretsiz kayıt olur. Abonelikler Google Play üzerinden aylık yenilenir ve istediğiniz zaman iptal edilebilir.';

  @override
  String get plansTestMode => 'Test modu: gerçek ödeme yok';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Planınız, hizmetlerinizin hangi dağıtım modlarını kullanabileceğini belirler.';

  @override
  String get adminPlansButton => 'Planlar ve fiyatlar';

  @override
  String adminNeedsPlan(String plan) {
    return '$plan gerekir';
  }

  @override
  String get adminSeniorTitle => 'Bekleme kıdemi';

  @override
  String get adminSeniorAfter => 'Garantili randevudan önceki kayıp sayısı';

  @override
  String get adminSeniorAfterHelp =>
      'Üst üste bu kadar çekilişi kaybeden önce randevu alır (2–10).';

  @override
  String get adminSeniorShare => 'Garantili randevuların azami %\'si';

  @override
  String get adminSeniorShareHelp =>
      'Geri kalanı her zamanki gibi kurayla dağıtılır (10–100).';

  @override
  String get adminSeniorDays => 'Kayıpların geçerliliğini yitirdiği gün sayısı';

  @override
  String get adminSeniorDaysHelp =>
      'Daha eski kayıplar artık sayılmaz (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Randevusuna gelmeyenler 14 gün engellenir; görevliler gelmeyenleri gişede işaretler.';

  @override
  String get adminSeniorNeedsId =>
      'Kıdem için gereklidir, böylece kayıplar kişiyi takip eder.';

  @override
  String adminNumberRange(int min, int max) {
    return '$min ile $max arasında bir tam sayı girin';
  }

  @override
  String get aboutPlansTitle => 'Planlar';

  @override
  String get aboutPlansBody =>
      'Kurumlar bir plan seçer; müşteriler her zaman ücretsiz kayıt olur.';

  @override
  String get aboutPlanFree => 'ilk gelen alır.';

  @override
  String get aboutPlanFair =>
      'aylık: kura, ağırlıklı kura, doğrulanabilir çekiliş, yarış yok, botlar tek kayıt alır.';

  @override
  String get aboutPlanSeniority =>
      'aylık: Adil plandaki her şey, ayrıca tekrarlanan kayıplardan sonra garantili randevu ve gelmeyenlere engel.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Bekleme kıdemi: üst üste $after çekilişi kaybeden herkes bu sefer garantili randevu alır. Randevuların en fazla %$share\'i en uzun bekleyenlere, geri kalanı kurayla verilir.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tur beklediniz.',
      one: '1 tur beklediniz.',
      zero: 'Henüz bir çekiliş kaybetmediniz.',
    );
    return '$_temp0 Üst üste $after kayıptan sonra randevunuz garantilidir.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n / $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Bu tur garantili randevuya hak kazandınız (randevuların en fazla %$share\'i en uzun bekleyenlere verilir).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kıdem · $n tur bekledi',
      one: 'Kıdem · 1 tur bekledi',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Kıdem olarak işaretli satırlar önce sıralanır (en çok kaybeden önce), ardından diğer herkes kura puanına göre. Kontrol bunu da yeniden hesaplar.';

  @override
  String get counterMarkNoShow => 'Gelmedi olarak işaretle';

  @override
  String get counterNoShowTitle => 'Gelmedi olarak işaretlensin mi?';

  @override
  String get counterNoShowBody =>
      'Bunu yalnızca kişi gelmediyse kullanın. Kıdem modunda bu hizmetten 14 gün engellenir.';

  @override
  String get counterNoShowDone => 'Gelmedi olarak işaretlendi';

  @override
  String get counterNoShowFailed => 'İşaretlenecek eşleşen randevu yok';
}
