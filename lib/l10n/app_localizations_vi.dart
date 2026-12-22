// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Hàng Chờ Công Bằng';

  @override
  String get notConfigured =>
      'Bản dựng này chưa có địa chỉ máy chủ.\nHãy dựng lại với SUPABASE_URL và SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Sao chép';

  @override
  String get copied => 'Đã sao chép';

  @override
  String get retry => 'Thử lại';

  @override
  String get cancel => 'Hủy';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get systemLanguage => 'Ngôn ngữ thiết bị';

  @override
  String get modeLottery => 'Bốc thăm';

  @override
  String get modeWeighted => 'Bốc thăm có trọng số';

  @override
  String get modeFifo => 'Ai đến trước được trước';

  @override
  String get modeLotteryHelp =>
      'Mọi người đăng ký trong một khoảng thời gian, sau đó bốc thăm mà ai cũng có thể kiểm chứng. Thời điểm đăng ký không quan trọng.';

  @override
  String get modeWeightedHelp =>
      'Giống bốc thăm, nhưng người đã trượt ở các đợt trước có cơ hội lớn hơn (tối đa 5 lần).';

  @override
  String get modeFifoHelp =>
      'Ai đăng ký trước nhận suất trước. Phù hợp khi có đủ suất cho mọi người.';

  @override
  String get errNotAllowed => 'Bạn không có quyền thực hiện thao tác này.';

  @override
  String get errWindowClosed => 'Đợt đăng ký đã đóng.';

  @override
  String get errWindowOpen =>
      'Dịch vụ này đã có một đợt đang mở. Hãy bốc thăm đợt đó trước.';

  @override
  String get errUserNotFound =>
      'Không có người dùng với email này. Họ cần đăng nhập vào ứng dụng một lần trước.';

  @override
  String get errInvalidInput =>
      'Dữ liệu không hợp lệ. Hãy kiểm tra các trường.';

  @override
  String get errSignIn => 'Hãy đăng nhập trước.';

  @override
  String get errSlugTaken => 'Mã tổ chức này đã được dùng. Hãy chọn mã khác.';

  @override
  String get errSlugFormat =>
      'Mã: chữ tiếng Anh thường, chữ số và dấu gạch ngang, từ 3 đến 30 ký tự.';

  @override
  String get errLogin => 'Sai email hoặc mật khẩu.';

  @override
  String get errOffline => 'Không có kết nối internet.';

  @override
  String errGeneric(String details) {
    return 'Đã xảy ra lỗi: $details';
  }

  @override
  String get modeSeniority => 'Bốc thăm có ưu tiên thâm niên chờ';

  @override
  String get modeSeniorityHelp =>
      'Vẫn bốc thăm, nhưng ai trượt nhiều lần liên tiếp sẽ được đảm bảo một suất lần sau. Không ai phải chờ mãi.';

  @override
  String get errPlanRequired =>
      'Chế độ phân bổ này không có trong gói của tổ chức bạn. Hãy nâng cấp gói trước.';

  @override
  String get errNoShowPenalty =>
      'Bạn đã vắng mặt ở lịch hẹn trước, nên không thể đăng ký dịch vụ này trong vài ngày.';

  @override
  String get errIdRequired =>
      'Chế độ thâm niên cần trường ID (vd. số CCCD) để mỗi người chỉ được tính một lần.';

  @override
  String get errPlanLimit =>
      'Bạn đã đạt giới hạn của gói. Hãy nâng cấp gói để thêm nữa.';

  @override
  String get plansNameBusiness => 'Doanh nghiệp';

  @override
  String get plansSuitsBusiness =>
      'Cho các trung tâm lớn phục vụ hàng nghìn khách mỗi tháng.';

  @override
  String plansMonthly(String n) {
    return 'Tối đa $n lượt đăng ký mỗi tháng';
  }

  @override
  String get plansMonthlyUnlimited => 'Không giới hạn đăng ký';

  @override
  String get plansVolumeNote =>
      'Giá theo quy mô của bạn: khi khách vượt quá gói, bạn chuyển sang gói tiếp theo. Không bao giờ từ chối khách.';

  @override
  String usageOf(String used, String limit) {
    return 'Tháng này: $used / $limit lượt đăng ký';
  }

  @override
  String usageUnlimited(String used) {
    return 'Tháng này: $used lượt đăng ký';
  }

  @override
  String get usageNear =>
      'Bạn đã dùng gần hết gói tháng này. Hãy nâng cấp để tiếp tục mở đợt đăng ký.';

  @override
  String usageGrace(String date) {
    return 'Bạn đã vượt giới hạn gói. Khách vẫn đăng ký được và bạn có thể mở đợt mới đến $date. Sau đó hãy nâng cấp.';
  }

  @override
  String get usageBlocked =>
      'Bạn đã vượt giới hạn gói. Hãy nâng cấp để mở đợt mới. Các đợt đang mở và lịch hẹn không bị ảnh hưởng.';

  @override
  String get errStoreUnavailable =>
      'Thiết bị này không có Google Play. Hãy cài đặt hoặc cập nhật Google Play rồi thử lại.';

  @override
  String get homeNavEntries => 'Lịch hẹn';

  @override
  String get homeNavOrgs => 'Tổ chức';

  @override
  String get homeNavAbout => 'Giới thiệu';

  @override
  String get aboutDeleteAccount => 'Xóa tài khoản của tôi';

  @override
  String get aboutDeleteTitle => 'Xóa tài khoản?';

  @override
  String get aboutDeleteBody =>
      'Tài khoản và các lượt đăng ký của bạn sẽ bị xóa vĩnh viễn, cùng mọi tổ chức mà bạn là quản trị viên duy nhất. Không thể hoàn tác.';

  @override
  String get authTagline =>
      'Đặt lịch không cần tranh giành, không có cò, cho mọi tổ chức tiếp nhận khách hàng.';

  @override
  String get authConfirmSent =>
      'Chúng tôi đã gửi liên kết xác nhận đến email của bạn. Mở nó trên điện thoại này và ứng dụng sẽ đăng nhập cho bạn.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Email không hợp lệ';

  @override
  String get authPassword => 'Mật khẩu';

  @override
  String authPasswordShort(int count) {
    return 'Ít nhất $count ký tự';
  }

  @override
  String get authSignUp => 'Tạo tài khoản';

  @override
  String get authSignIn => 'Đăng nhập';

  @override
  String get authHaveAccount => 'Đã có tài khoản: đăng nhập';

  @override
  String get authNoAccount => 'Chưa có tài khoản: tạo mới';

  @override
  String get homeTabExplore => 'Tìm';

  @override
  String get homeTabEntries => 'Lịch hẹn';

  @override
  String get homeTabOrgs => 'Tổ chức';

  @override
  String get homeTabAbout => 'Giới thiệu';

  @override
  String get homeExploreTitle => 'Tìm tổ chức';

  @override
  String get homeExploreHero =>
      'Xin chào! Nhập mã tổ chức để xem dịch vụ và đăng ký.';

  @override
  String get homeEnterCode => 'Nhập mã tổ chức';

  @override
  String get homeEnterCodeHelp =>
      'Tổ chức sẽ cung cấp mã như clinic-sami, hoặc mã QR để quét.';

  @override
  String get homeOpen => 'Mở';

  @override
  String get homeExploreNote =>
      'Ứng dụng chung cho mọi tổ chức, hữu ích nhất khi nhu cầu vượt quá số suất. Chi tiết trong \"Giới thiệu\".';

  @override
  String get homeEntriesHero => 'Mọi lịch hẹn bạn đã đăng ký và kết quả.';

  @override
  String get homeEntriesEmpty => 'Bạn chưa đăng ký lịch hẹn nào.';

  @override
  String get homeStatusCancelled => 'Đã hủy';

  @override
  String homeStatusRegistered(String time) {
    return 'Đã đăng ký · bốc thăm $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Lịch hẹn của bạn: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Danh sách chờ · thứ hạng $rank';
  }

  @override
  String get homeOrgsHero => 'Tổ chức bạn quản lý hoặc làm việc.';

  @override
  String get homeRoleAdmin => 'Quản trị';

  @override
  String get homeRoleStaff => 'Nhân viên';

  @override
  String get homeOrgsEmpty =>
      'Bạn chưa quản lý tổ chức nào. Nếu bạn đặt lịch cho khách hàng, hãy tạo tổ chức của bạn.';

  @override
  String get homeCreateOrg => 'Tạo tổ chức mới';

  @override
  String get aboutHero =>
      'Đặt lịch công bằng: không tranh giành, không bot, không cò.';

  @override
  String get aboutWhoTitle => 'Ứng dụng này dành cho ai?';

  @override
  String get aboutWhoBody =>
      'Mọi tổ chức đặt lịch cho khách hàng: phòng khám, trường đại học, trung tâm đào tạo, cửa hàng, văn phòng dịch vụ hay cơ quan nhà nước.';

  @override
  String get aboutWhereTitle => 'Hữu ích nhất ở đâu?';

  @override
  String get aboutWhereBody =>
      'Khi nhu cầu vượt quá số suất, mọi người tranh nhau trong giây đầu tiên, bot giành suất và cò bán lại:';

  @override
  String get aboutWhereList =>
      '• Bác sĩ kín lịch hàng tháng\n• Đăng ký môn học có số chỗ giới hạn\n• Mở bán sản phẩm số lượng có hạn\n• Dịch vụ công đông đúc';

  @override
  String get aboutWhenNotTitle => 'Khi nào bạn không cần nó?';

  @override
  String get aboutWhenNotBody =>
      'Nếu số suất đủ cho mọi người, bất kỳ ứng dụng đặt lịch thông thường nào cũng được. Bạn cũng có thể chọn \"ai đến trước được trước\" ở đây và nó hoạt động như đặt lịch bình thường.';

  @override
  String get aboutHowTitle => 'Hoạt động thế nào?';

  @override
  String get aboutHowBody =>
      '1. Tổ chức mở một đợt đăng ký và công bố dấu vân tay của một số bí mật trước khi đăng ký bắt đầu.\n2. Mọi người đăng ký một lần, bất cứ lúc nào trong đợt. Nhanh không giúp được gì.\n3. Sau khi đóng, việc bốc thăm diễn ra và số bí mật được công bố, nên ai cũng có thể tính lại trên điện thoại và nhận cùng kết quả.\n4. Lịch hẹn thuộc về chủ sở hữu và không thể chuyển nhượng. Nếu bị hủy, nó tự động chuyển cho người kế tiếp.';

  @override
  String get aboutFairTitle =>
      'Sao không ai đến trước được trước? Bốc thăm có công bằng không?';

  @override
  String get aboutFairBody =>
      '• Khi số suất ít hơn số người đăng ký, cơ chế đến trước được trước có lợi cho bot, mạng nhanh hơn và cò, những kẻ giành hết suất trong giây đầu tiên rồi bán lại.\n• Khi bốc thăm, mọi người đăng ký trước hạn chót có cơ hội y hệt nhau. Đăng ký sớm không được lợi, đăng ký muộn không bị thiệt; hạn chót được công khai.\n• Ở chế độ có trọng số, người từng trượt có thêm cơ hội, tối đa 5 lần.\n• Ai cũng có thể tự kiểm chứng kết quả bốc thăm.\n• Nếu đủ suất cho mọi người, tổ chức có thể chọn \"ai đến trước được trước\".';

  @override
  String get aboutSignOut => 'Đăng xuất';

  @override
  String get orgTitle => 'Tổ chức';

  @override
  String get orgNotFound => 'Không có tổ chức với mã này.';

  @override
  String get orgYouAdmin => 'Bạn quản lý tổ chức này';

  @override
  String get orgYouStaff => 'Bạn làm việc tại tổ chức này';

  @override
  String get orgManage => 'Quản lý tổ chức và dịch vụ';

  @override
  String get orgNoServices => 'Chưa có dịch vụ.';

  @override
  String get orgNoWindow => 'Hiện không có đợt đăng ký';

  @override
  String orgDrawn(String slots) {
    return 'Đã bốc thăm · $slots suất';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Mở đăng ký đến $time · $slots suất · $count người đã đăng ký';
  }

  @override
  String get orgClosed => 'Đã hết hạn đăng ký · chờ bốc thăm';

  @override
  String get orgOpen => 'Đang mở';

  @override
  String get orgClosedChip => 'Đã đóng';

  @override
  String get winTitle => 'Lịch hẹn';

  @override
  String get winDrawn => 'Đã bốc thăm';

  @override
  String get winOpen => 'Đang mở đăng ký';

  @override
  String get winClosed => 'Đã đóng đăng ký';

  @override
  String winClosesAt(String time) {
    return 'Đóng đăng ký: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Đã đóng đăng ký lúc: $time';
  }

  @override
  String get winCommitLabel =>
      'Dấu vân tay của số bí mật, công bố trước khi đăng ký';

  @override
  String get winCloseAndAssign => 'Đóng đăng ký và phân suất';

  @override
  String get winCloseAndDraw => 'Đóng đăng ký và bốc thăm';

  @override
  String get winDrawConfirmTitle => 'Tiến hành bốc thăm?';

  @override
  String get winDrawConfirmBody =>
      'Đăng ký sẽ đóng ngay lập tức. Không thể hoàn tác.';

  @override
  String get winDrawDone => 'Đã bốc thăm xong';

  @override
  String get winCounterCheck => 'Kiểm tra tại quầy';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Tài khoản này hoặc $idLabel đã được đăng ký. Mỗi người chỉ đăng ký một lần.';
  }

  @override
  String get winIdentifier => 'mã định danh';

  @override
  String get winClosedNotRegistered =>
      'Đăng ký đã đóng. Bạn không đăng ký trong đợt này.';

  @override
  String get winRegisterOnce => 'Đăng ký một lần';

  @override
  String get winNoRush =>
      'Không cần vội: người đăng ký đầu tiên cũng như người cuối cùng.';

  @override
  String get winFullName => 'Họ và tên';

  @override
  String get winEnterName => 'Nhập tên của bạn';

  @override
  String get winIdentHelper =>
      'Được lưu dưới dạng dấu vân tay mã hóa, không phải dạng số. Bạn sẽ được yêu cầu xuất trình tại quầy.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Nhập $idLabel';
  }

  @override
  String get winRegister => 'Đăng ký';

  @override
  String get winYouCancelled => 'Bạn đã hủy đăng ký trong đợt này.';

  @override
  String get winCancelConfirmTitle => 'Hủy đăng ký?';

  @override
  String get winCancelLoseSlot =>
      'Suất của bạn sẽ chuyển cho người kế tiếp và không thể lấy lại.';

  @override
  String get winCancelNoDraw => 'Bạn sẽ không tham gia bốc thăm.';

  @override
  String get winCancelled => 'Đã hủy';

  @override
  String get winCancelMine => 'Hủy đăng ký của tôi';

  @override
  String get winYouAreRegistered => 'Bạn đã đăng ký';

  @override
  String winDrawAfter(String time) {
    return 'Bốc thăm diễn ra sau $time. Hãy quay lại lúc đó để xem kết quả.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bạn có $count cơ hội vì chưa trúng ở các đợt trước.',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Bạn đang trong danh sách chờ';

  @override
  String winWaitlistRank(int rank) {
    return 'Vị trí của bạn là $rank. Nếu ai đó phía trước hủy, suất của họ tự động chuyển cho bạn.';
  }

  @override
  String get winYouGotSlot => 'Bạn đã có lịch hẹn';

  @override
  String get winShowCode =>
      'Xuất trình mã này tại quầy. Mã không thể chuyển cho người khác.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Xuất trình mã này cùng $idLabel của bạn tại quầy. Mã không thể chuyển cho người khác.';
  }

  @override
  String get winStatAttempts => 'Yêu cầu đã gửi';

  @override
  String get winStatRegistered => 'Đã đăng ký';

  @override
  String get winStatRejected => 'Trùng lặp bị từ chối';

  @override
  String get winStatSlots => 'Suất còn trống';

  @override
  String get winBoardTitle => 'Kết quả công khai';

  @override
  String get winBoardHint =>
      'Nhấn giữ một tên để hủy lịch hẹn của họ (ví dụ: không đến).';

  @override
  String get winBoardEmpty => 'Không ai đăng ký.';

  @override
  String get winStatusCancelled => 'Đã hủy';

  @override
  String get winStatusWaitlist => 'Danh sách chờ';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cơ hội',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Bạn';

  @override
  String winCancelEntryTitle(String name) {
    return 'Hủy lịch hẹn của $name?';
  }

  @override
  String get winCancelEntryBody => 'Suất sẽ chuyển cho người kế tiếp.';

  @override
  String get winVerifyBadCommit =>
      'Số bí mật không khớp với dấu vân tay đã công bố trước khi đăng ký.';

  @override
  String get winVerifyOk =>
      'Số bí mật khớp với dấu vân tay, và thứ tự tính trên điện thoại của bạn khớp hoàn toàn với thứ tự đã công bố.';

  @override
  String get winVerifyBadOrder =>
      'Số bí mật đúng, nhưng thứ tự đã công bố không khớp với kết quả tính!';

  @override
  String get winVerifyTitle => 'Không cần tin ai: tự kiểm chứng';

  @override
  String get winVerifyBody =>
      'Đây là số bí mật được công bố sau khi bốc thăm. Điện thoại của bạn tính thứ tự từ số này mà không cần hỏi máy chủ.';

  @override
  String get winVerifyButton => 'Tính lại trên điện thoại của tôi';

  @override
  String get counterTitle => 'Kiểm tra tại quầy';

  @override
  String get counterCode => 'Mã lịch hẹn';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel được xuất trình';
  }

  @override
  String get counterCheck => 'Kiểm tra';

  @override
  String get counterValid => 'Lịch hẹn hợp lệ';

  @override
  String get counterNoMatch =>
      'Không khớp: mã sai, đã bị hủy hoặc không thuộc về người này.';

  @override
  String get adminNewOrg => 'Tổ chức mới';

  @override
  String get adminNewOrgIntro =>
      'Ứng dụng dùng được cho mọi tổ chức có đặt lịch hẹn. Hữu ích nhất khi nhu cầu vượt quá khả năng phục vụ của bạn: bốc thăm chấm dứt tranh giành, đặt lịch bằng bot và bán lại suất.';

  @override
  String get adminOrgDetails => 'Thông tin tổ chức';

  @override
  String get adminOrgName => 'Tên tổ chức';

  @override
  String get adminOrgNameHint => 'Phòng khám BS. Sami';

  @override
  String get adminEnterName => 'Nhập tên';

  @override
  String get adminShareCode => 'Mã chia sẻ';

  @override
  String get adminShareCodeHelper => 'Khách hàng nhập mã này';

  @override
  String get adminSlugInvalid =>
      'Chữ tiếng Anh thường, chữ số và dấu gạch ngang (3–30)';

  @override
  String get adminShortDescOptional => 'Mô tả ngắn (tùy chọn)';

  @override
  String get adminCreate => 'Tạo';

  @override
  String get adminShareTitle => 'Chia sẻ tổ chức với khách hàng';

  @override
  String get adminShareHint => 'Khách hàng nhập mã này trong \"Tìm tổ chức\".';

  @override
  String get adminServices => 'Dịch vụ';

  @override
  String get adminNoServices => 'Chưa có dịch vụ';

  @override
  String get adminEdit => 'Sửa';

  @override
  String get adminOpenWindowTooltip => 'Mở đợt đăng ký';

  @override
  String get adminAddService => 'Thêm dịch vụ';

  @override
  String get adminTeam => 'Nhóm';

  @override
  String get adminTeamHelp =>
      'Nhân viên kiểm tra lịch hẹn tại quầy và hủy người không đến. Quản trị viên quản lý mọi thứ. Người được thêm phải đăng nhập ứng dụng một lần trước.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Nhân viên';

  @override
  String get adminRoleAdmin => 'Quản trị';

  @override
  String get adminRoleCustomer => 'Khách hàng';

  @override
  String get adminAdded => 'Đã thêm';

  @override
  String get adminAdd => 'Thêm';

  @override
  String get adminNewService => 'Dịch vụ mới';

  @override
  String get adminEditService => 'Sửa dịch vụ';

  @override
  String get adminServiceDetails => 'Thông tin dịch vụ';

  @override
  String get adminServiceName => 'Tên dịch vụ';

  @override
  String get adminServiceNameHint => 'Khám lần đầu';

  @override
  String get adminBranchOptional => 'Chi nhánh hoặc địa điểm (tùy chọn)';

  @override
  String get adminDescOptional => 'Mô tả (tùy chọn)';

  @override
  String get adminAllocationMode => 'Cách phân suất';

  @override
  String get adminPreventDuplicates => 'Ngăn đăng ký trùng';

  @override
  String get adminPreventDuplicatesHelp =>
      'Luôn luôn: mỗi tài khoản đăng ký một lần. Bạn cũng có thể yêu cầu một số được kiểm tra tại quầy, để một người không thể đăng ký bằng nhiều tài khoản.';

  @override
  String get adminRequireId => 'Yêu cầu khách hàng nhập số giấy tờ';

  @override
  String get adminFieldName => 'Tên trường';

  @override
  String get adminFieldNameHint => 'Số CCCD, số hồ sơ, mã sinh viên…';

  @override
  String get adminEnterFieldName => 'Nhập tên trường';

  @override
  String get adminSave => 'Lưu';

  @override
  String get adminSaved => 'Đã lưu';

  @override
  String adminWindowTitle(String name) {
    return 'Đợt: $name';
  }

  @override
  String get adminWhenCloses => 'Khi nào đóng đăng ký?';

  @override
  String get adminFifoCloseHint =>
      'Bạn cũng có thể phân suất sớm hơn từ trang của đợt.';

  @override
  String get adminLotteryCloseHint =>
      'Sau đó nhấn \"Bốc thăm\" trên trang của đợt. Bạn cũng có thể bốc thăm sớm.';

  @override
  String get adminSlotsToHandOut => 'Số suất phân phát';

  @override
  String adminFromDay(String date) {
    return 'Từ $date';
  }

  @override
  String get adminDaysCount => 'Số ngày';

  @override
  String adminFromTime(String time) {
    return 'Từ $time';
  }

  @override
  String adminToTime(String time) {
    return 'Đến $time';
  }

  @override
  String get adminSlotLength => 'Thời lượng mỗi suất';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
      one: '1 phút',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tổng: $count suất',
      one: 'Tổng: 1 suất',
      zero: 'Không có suất',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Suất đầu tiên phải sau khi đóng đăng ký.';

  @override
  String adminMaxSlots(int max) {
    return 'Tối đa $max suất mỗi đợt.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count nữa';
  }

  @override
  String get adminRegistrationOpened => 'Đã mở đăng ký';

  @override
  String get adminOpenAndPublish =>
      'Mở đăng ký và công bố dấu vân tay của số bí mật';

  @override
  String get plansNameFree => 'Miễn phí';

  @override
  String get plansNameFair => 'Công bằng';

  @override
  String get plansNameSeniority => 'Thâm niên';

  @override
  String get plansTitle => 'Gói & giá';

  @override
  String get plansHero =>
      'Tổ chức trả tiền gói. Khách hàng luôn đăng ký miễn phí.';

  @override
  String plansCurrentIs(String plan) {
    return 'Gói hiện tại: $plan';
  }

  @override
  String get plansCurrent => 'Gói hiện tại';

  @override
  String get plansUpgrade => 'Nâng cấp';

  @override
  String get plansChoose => 'Chọn';

  @override
  String plansUpgraded(String plan) {
    return 'Tổ chức của bạn đã chuyển sang gói $plan';
  }

  @override
  String get plansFreePrice => 'Miễn phí';

  @override
  String plansPerMonth(String price) {
    return '$price / tháng';
  }

  @override
  String get plansSuitsFree =>
      'Cho nơi nhu cầu hiếm khi vượt số suất: ai đến trước được trước.';

  @override
  String get plansSuitsFair =>
      'Cho nơi đông đúc người ta tranh suất: bốc thăm công bằng, kiểm chứng được chấm dứt cuộc đua và bot.';

  @override
  String get plansSuitsSeniority =>
      'Cho suất khan hiếm mà có người cứ trượt mãi: ai chờ lâu nhất được đảm bảo lượt.';

  @override
  String get plansFeatFifo => 'Ai đến trước được trước';

  @override
  String get plansFeatOneEntry => 'Mỗi ID một lượt đăng ký';

  @override
  String get plansFeatSlotOwner => 'Suất gắn với chủ, kiểm tra tại quầy';

  @override
  String get plansFeatReassign => 'Suất bị hủy được tự động phân bổ lại';

  @override
  String get plansFeatLottery => 'Bốc thăm: không phải tranh ở giây mở cửa';

  @override
  String get plansFeatWeighted =>
      'Bốc thăm có trọng số (nhóm ưu tiên có nhiều cơ hội hơn)';

  @override
  String get plansFeatVerifiable =>
      'Bốc thăm kiểm chứng được, ai cũng kiểm tra được';

  @override
  String get plansFeatNoSprint => 'Không phải chạy đua ở giây mở đăng ký';

  @override
  String get plansFeatBots => 'Bot chỉ được một lượt, như mọi người';

  @override
  String get plansFeatSeniority =>
      'Bốc thăm có ưu tiên thâm niên chờ: sau N lần trượt liên tiếp, được đảm bảo suất';

  @override
  String get plansFeatNoShow => 'Người vắng mặt bị chặn 14 ngày';

  @override
  String get plansCompareTitle => 'So sánh công bằng';

  @override
  String get plansRowPrice => 'Khách hàng đăng ký miễn phí';

  @override
  String get plansRowOneEntry => 'Mỗi người một lượt đăng ký';

  @override
  String get plansRowNoRace => 'Không tranh giây đầu tiên';

  @override
  String get plansRowBots => 'Bot không có lợi thế';

  @override
  String get plansRowVerifiable => 'Kết quả kiểm chứng được';

  @override
  String get plansRowPriority => 'Ưu tiên người đã chờ';

  @override
  String get plansRowLosers => 'Đảm bảo suất sau nhiều lần trượt';

  @override
  String get plansRowNoShow => 'Phạt người vắng mặt';

  @override
  String get plansCompareLegend =>
      '✓ có · ◐ một phần (bốc thăm có trọng số tăng cơ hội, không đảm bảo) · ✗ không có';

  @override
  String get plansNote =>
      'Khách hàng luôn đăng ký miễn phí. Gói đăng ký gia hạn hằng tháng qua Google Play và có thể hủy bất cứ lúc nào.';

  @override
  String get plansTestMode => 'Chế độ thử: không thanh toán thật';

  @override
  String get adminPlanTitle => 'Gói';

  @override
  String get adminPlanHelp =>
      'Gói của bạn quyết định dịch vụ dùng được những chế độ phân bổ nào.';

  @override
  String get adminPlansButton => 'Gói & giá';

  @override
  String adminNeedsPlan(String plan) {
    return 'cần gói $plan';
  }

  @override
  String get adminSeniorTitle => 'Thâm niên chờ';

  @override
  String get adminSeniorAfter => 'Số lần trượt trước khi được đảm bảo suất';

  @override
  String get adminSeniorAfterHelp =>
      'Ai trượt liên tiếp đủ số lần này sẽ được nhận suất trước (2–10).';

  @override
  String get adminSeniorShare => '% suất đảm bảo tối đa';

  @override
  String get adminSeniorShareHelp =>
      'Phần còn lại bốc thăm như thường (10–100).';

  @override
  String get adminSeniorDays => 'Số ngày trước khi lần trượt hết hạn';

  @override
  String get adminSeniorDaysHelp =>
      'Các lần trượt cũ hơn không còn được tính (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Người bỏ lỡ suất sẽ bị chặn 14 ngày; nhân viên đánh dấu vắng mặt tại quầy.';

  @override
  String get adminSeniorNeedsId =>
      'Bắt buộc cho chế độ thâm niên, để các lần trượt gắn với đúng người.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Nhập số nguyên từ $min đến $max';
  }

  @override
  String get aboutPlansTitle => 'Gói';

  @override
  String get aboutPlansBody =>
      'Tổ chức chọn gói; khách hàng luôn đăng ký miễn phí.';

  @override
  String get aboutPlanFree => 'ai đến trước được trước.';

  @override
  String get aboutPlanFair =>
      'mỗi tháng: bốc thăm, bốc thăm có trọng số, bốc thăm kiểm chứng được, không chạy đua, bot chỉ một lượt.';

  @override
  String get aboutPlanSeniority =>
      'mỗi tháng: mọi tính năng của gói Công bằng cùng suất đảm bảo sau nhiều lần trượt và chặn người vắng mặt.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Thâm niên chờ: ai đã trượt $after lần bốc thăm liên tiếp được đảm bảo suất lần này. Tối đa $share% số suất dành cho người chờ lâu nhất, phần còn lại bốc thăm.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bạn đã chờ $n vòng.',
      one: 'Bạn đã chờ 1 vòng.',
      zero: 'Bạn chưa trượt lần bốc thăm nào.',
    );
    return '$_temp0 Sau $after lần trượt liên tiếp, suất của bạn được đảm bảo.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n / $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Bạn đủ điều kiện nhận suất đảm bảo vòng này (tối đa $share% số suất dành cho người chờ lâu nhất).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Thâm niên · đã chờ $n vòng',
      one: 'Thâm niên · đã chờ 1 vòng',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Các dòng gắn nhãn Thâm niên được xếp trước (trượt nhiều nhất trước), sau đó những người khác theo điểm bốc thăm. Việc kiểm tra cũng tính lại điều này.';

  @override
  String get counterMarkNoShow => 'Đánh dấu vắng mặt';

  @override
  String get counterNoShowTitle => 'Đánh dấu vắng mặt?';

  @override
  String get counterNoShowBody =>
      'Chỉ dùng khi người đó không đến. Ở chế độ thâm niên, họ sẽ bị chặn khỏi dịch vụ này trong 14 ngày.';

  @override
  String get counterNoShowDone => 'Đã đánh dấu vắng mặt';

  @override
  String get counterNoShowFailed => 'Không có lịch hẹn phù hợp để đánh dấu';
}
