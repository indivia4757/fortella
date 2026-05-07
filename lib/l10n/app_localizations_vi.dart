// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => 'Xem Chỉ Tay';

  @override
  String get faceReading => 'Phân Tích Khuôn Mặt';

  @override
  String get palmInstruction => 'Khám phá vận mệnh qua đường chỉ tay của bạn';

  @override
  String get faceInstruction => 'Chụp hoặc chọn ảnh khuôn mặt của bạn';

  @override
  String get aiAnalysisDescription =>
      'AI phân tích vận mệnh và\ntạo báo cáo riêng cho bạn';

  @override
  String get palmAnalysisDescription =>
      'Chỉ cần một tay cũng đủ phân tích.\nCả hai tay sẽ chính xác hơn';

  @override
  String get leftHand => 'Tay Trái';

  @override
  String get rightHand => 'Tay Phải';

  @override
  String get leftHandDescription => 'Tính cách bẩm sinh';

  @override
  String get rightHandDescription => 'Xu hướng hiện tại';

  @override
  String get leftHandDetail => 'Tính cách và khả năng tự nhiên';

  @override
  String get rightHandDetail => 'Tình hình hiện tại và thành quả nỗ lực';

  @override
  String get takePhoto => 'Chụp Ảnh';

  @override
  String get retakePhoto => 'Chụp Lại';

  @override
  String get takeFromCamera => 'Chụp từ Camera';

  @override
  String get selectFromGallery => 'Chọn từ Thư viện';

  @override
  String get selectAgain => 'Chọn Lại';

  @override
  String get analyzeFortune => 'Xem Vận Mệnh';

  @override
  String get comprehensivePalmAnalysis => 'Kết Quả Xem Chỉ Tay';

  @override
  String get leftHandAnalysis => 'Phân Tích Tay Trái';

  @override
  String get rightHandAnalysis => 'Phân Tích Tay Phải';

  @override
  String get analyzingPhoto => 'AI đang phân tích ảnh của bạn...';

  @override
  String get error => 'Lỗi';

  @override
  String get ok => 'OK';

  @override
  String imageSelectionError(Object error) {
    return 'Lỗi chọn ảnh: $error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return 'Lỗi phân tích: $error';
  }

  @override
  String get comprehensivePalmResult => 'Kết Quả Xem Chỉ Tay';

  @override
  String get leftHandResult => 'Kết Quả Tay Trái';

  @override
  String get rightHandResult => 'Kết Quả Tay Phải';

  @override
  String get faceReadingResult => 'Kết Quả Xem Tướng Mặt';

  @override
  String get aiFortuneDescription => 'AI tiết lộ vận mệnh riêng của bạn';

  @override
  String get fortuneCheckDescription =>
      'Chụp ảnh lòng bàn tay và\nkhám phá vận mệnh của bạn';

  @override
  String get leftHandLabel => 'Tay Trái (Bẩm sinh)';

  @override
  String get rightHandLabel => 'Tay Phải (Hiện tại)';

  @override
  String get analyzeComprehensivePalm => 'Xem Tổng Hợp Chỉ Tay';

  @override
  String get analyzeLeftHand => 'Phân Tích Tay Trái';

  @override
  String get analyzeRightHand => 'Phân Tích Tay Phải';

  @override
  String get analysisInProgress => 'Đang đọc vận mệnh của bạn...';

  @override
  String get copyResult => 'Sao Chép Kết Quả';

  @override
  String get shareResult => 'Chia Sẻ Kết Quả';

  @override
  String get copiedToClipboard => 'Đã sao chép vào bộ nhớ tạm';

  @override
  String get shareTitle => 'Fortella - Kết Quả Vận Mệnh';

  @override
  String get coupleCompatibility => 'Hợp Tuổi';

  @override
  String get coupleCompatibilityDescription =>
      'AI phân tích độ hợp giữa hai người';

  @override
  String get coupleCompatibilityAnalysis => 'Kết Quả Hợp Tuổi';

  @override
  String get faceCompatibilityDescription =>
      'Tải lên ảnh khuôn mặt hai người\nđể phân tích hợp tuổi';

  @override
  String get palmCompatibilityDescription =>
      'Tải lên ảnh chỉ tay hai người\nđể phân tích hợp tuổi';

  @override
  String get analysisMethodSelection => 'Chọn Phương Pháp Phân Tích';

  @override
  String get faceCompatibility => 'Hợp Tướng Mặt';

  @override
  String get faceAnalysis => 'Xem Tướng Mặt';

  @override
  String get palmCompatibility => 'Hợp Chỉ Tay';

  @override
  String get palmAnalysis => 'Xem Chỉ Tay';

  @override
  String get firstPerson => 'Người Thứ Nhất';

  @override
  String get secondPerson => 'Người Thứ Hai';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Thư viện';

  @override
  String get analyzeCompatibility => 'Phân Tích Hợp Tuổi';

  @override
  String get analyzePalmCompatibility => 'Phân Tích Hợp Chỉ Tay';

  @override
  String get analyzingCompatibility => 'Đang phân tích hợp tuổi...';

  @override
  String get analyzingPalmCompatibility => 'Đang phân tích hợp chỉ tay...';

  @override
  String get compatibilityAnalysisResult => 'Kết Quả Hợp Tuổi';

  @override
  String get palmCompatibilityAnalysisResult => 'Kết Quả Hợp Chỉ Tay';

  @override
  String compatibilityAnalysisError(Object error) {
    return 'Lỗi phân tích hợp tuổi: $error';
  }

  @override
  String get reportContent => 'Báo Cáo Nội Dung';

  @override
  String get reportTitle => 'Báo Cáo Nội Dung Không Phù Hợp';

  @override
  String get reportDescription =>
      'Nếu bạn phát hiện nội dung không phù hợp hoặc gây khó chịu, vui lòng báo cáo cho chúng tôi.';

  @override
  String get reportReasonHint => 'Vui lòng mô tả lý do báo cáo...';

  @override
  String get cancel => 'Hủy';

  @override
  String get submit => 'Gửi';

  @override
  String get reportSubmitted => 'Báo cáo đã được gửi thành công';

  @override
  String reportError(Object error) {
    return 'Gửi báo cáo thất bại: $error';
  }

  @override
  String get adWatchedAutoAnalysis =>
      'Đã xem quảng cáo - tự động bắt đầu phân tích.';

  @override
  String get adSkippedPalmMessage =>
      'Xem quảng cáo để sử dụng xem chỉ tay. Vui lòng nhấn nút lần nữa.';

  @override
  String get adSkippedFaceMessage =>
      'Xem quảng cáo để sử dụng xem tướng mặt. Vui lòng nhấn nút lần nữa.';

  @override
  String get adLoadingPalmMessage =>
      'Đang tải quảng cáo. Vui lòng thử xem chỉ tay lại sau giây lát.';

  @override
  String get adLoadingFaceMessage =>
      'Đang tải quảng cáo. Vui lòng thử xem tướng mặt lại sau giây lát.';

  @override
  String get adNotWatchedMessage =>
      'Chưa xem quảng cáo. Vui lòng nhấn nút phân tích lần nữa hoặc xem quảng cáo.';

  @override
  String get adLoadingWaitMessage =>
      'Đang tải quảng cáo. Vui lòng thử lại sau giây lát.';

  @override
  String copyFailed(Object error) {
    return 'Sao chép thất bại: $error';
  }

  @override
  String shareFailed(Object error) {
    return 'Chia sẻ thất bại: $error';
  }

  @override
  String get reportProcessing => 'Đang xử lý báo cáo...';

  @override
  String get unknownError => 'Đã xảy ra lỗi không xác định.';

  @override
  String get profileSettings => 'Cài Đặt Hồ Sơ';

  @override
  String get name => 'Tên';

  @override
  String get nameHint => 'Nhập tên của bạn';

  @override
  String get birthDate => 'Ngày Sinh';

  @override
  String get birthDateHint => 'Chọn ngày sinh của bạn';

  @override
  String get birthTime => 'Giờ Sinh';

  @override
  String get birthTimeHint => 'Chọn giờ sinh của bạn';

  @override
  String get gender => 'Giới Tính';

  @override
  String get male => 'Nam';

  @override
  String get female => 'Nữ';

  @override
  String get profileInfo => 'Thông Tin Hồ Sơ';

  @override
  String get saveProfile => 'Lưu Hồ Sơ';

  @override
  String get profileSaved => 'Hồ sơ đã được lưu thành công.';

  @override
  String get notification => 'Thông Báo';

  @override
  String get enterName => 'Vui lòng nhập tên của bạn.';

  @override
  String get selectBirthDate => 'Vui lòng chọn ngày sinh.';

  @override
  String get selectBirthTime => 'Vui lòng chọn giờ sinh.';

  @override
  String get selectGender => 'Vui lòng chọn giới tính.';

  @override
  String get age => 'Tuổi';

  @override
  String ageYears(Object age) {
    return '$age tuổi';
  }

  @override
  String get birthTimeLabel => 'Giờ Sinh';

  @override
  String get fortuneInfo => 'Hồ Sơ Vận Mệnh';

  @override
  String get zodiacSign => 'Cung Hoàng Đạo';

  @override
  String get chineseZodiac => 'Con Giáp';

  @override
  String get fourPillars => 'Tứ Trụ';

  @override
  String get palmImages => 'Ảnh Chỉ Tay';

  @override
  String get addImage => 'Thêm';

  @override
  String get changeImage => 'Đổi';

  @override
  String get deleteImage => 'Xóa';

  @override
  String get selectImageSource => 'Chọn Nguồn Ảnh';

  @override
  String get leftHandImageSaved => 'Ảnh tay trái đã được lưu.';

  @override
  String get rightHandImageSaved => 'Ảnh tay phải đã được lưu.';

  @override
  String get imageSaveFailed => 'Lưu ảnh thất bại.';

  @override
  String imageSelectionFailed(Object error) {
    return 'Lỗi chọn ảnh: $error';
  }

  @override
  String get deleteImageTitle => 'Xóa Ảnh';

  @override
  String get deleteLeftHandConfirm => 'Bạn có muốn xóa ảnh tay trái không?';

  @override
  String get deleteRightHandConfirm => 'Bạn có muốn xóa ảnh tay phải không?';

  @override
  String get leftHandImageDeleted => 'Ảnh tay trái đã được xóa.';

  @override
  String get rightHandImageDeleted => 'Ảnh tay phải đã được xóa.';

  @override
  String get selectImageMethod => 'Chọn Phương Thức Lấy Ảnh';

  @override
  String get useProfileImage => 'Dùng Ảnh Hồ Sơ';

  @override
  String noProfileImage(Object hand) {
    return 'Chưa có ảnh $hand trong hồ sơ.';
  }

  @override
  String get sajuFortune => 'Xem Tứ Trụ';

  @override
  String get sajuFortuneDescription =>
      'Khám phá vận mệnh bẩm sinh qua ngày giờ sinh';

  @override
  String get biorhythm => 'Nhịp Sinh Học';

  @override
  String get todayFortune => 'Vận Mệnh Hôm Nay';

  @override
  String get monthlyFortune => 'Vận Mệnh Tháng Này';

  @override
  String get biorhythmDescription => 'Kiểm tra thể chất, tinh thần và trí tuệ';

  @override
  String get todayFortuneDescription =>
      'Năng lượng và vận may đang chờ bạn hôm nay';

  @override
  String get monthlyFortuneDescription =>
      'Xu hướng chính và thời điểm may mắn tháng này';

  @override
  String get adRequired => 'Cần Xem Quảng Cáo';

  @override
  String adRequiredMessage(Object feature) {
    return 'Chưa xem hết quảng cáo.\nVui lòng xem quảng cáo để truy cập $feature.';
  }

  @override
  String get biorhythmAdRequired =>
      'Vui lòng xem quảng cáo để xem nhịp sinh học.';

  @override
  String get todayFortuneAdRequired => 'Xem quảng cáo để xem vận mệnh hôm nay.';

  @override
  String get monthlyFortuneAdRequired =>
      'Xem quảng cáo để xem vận mệnh tháng này.';

  @override
  String get palmAdRequired =>
      'Xem quảng cáo để sử dụng xem chỉ tay.\nVui lòng thử lại.';

  @override
  String get sajuAdRequired =>
      'Xem quảng cáo để sử dụng xem Tứ Trụ.\nVui lòng thử lại.';

  @override
  String get compatibilityAdRequired =>
      'Xem quảng cáo để sử dụng xem hợp tuổi.\nVui lòng thử lại.';

  @override
  String get analyzing => 'Đang Phân Tích';

  @override
  String get calculatingBiorhythm => 'Đang tính toán nhịp sinh học...';

  @override
  String get generatingTodayFortune =>
      'Đang tạo vận mệnh hôm nay\ndựa trên hồ sơ của bạn...';

  @override
  String get generatingMonthlyFortune =>
      'Đang tạo vận mệnh tháng\ndựa trên hồ sơ của bạn...';

  @override
  String get analyzeBiorhythm => 'Xem Nhịp Sinh Học';

  @override
  String get generateTodayFortune => 'Xem Vận Mệnh Hôm Nay';

  @override
  String get generateMonthlyFortune => 'Xem Vận Mệnh Tháng Này';

  @override
  String get biorhythmAnalysisDescription =>
      'Phân tích nhịp thể chất, tinh thần\nvà trí tuệ dựa trên ngày sinh.';

  @override
  String get todayFortuneAnalysisDescription =>
      'AI tạo vận mệnh hôm nay\ndựa trên hồ sơ của bạn.';

  @override
  String get monthlyFortuneAnalysisDescription =>
      'AI tạo vận mệnh tháng\ndựa trên hồ sơ của bạn.';

  @override
  String get profileRequired => 'Cần Tạo Hồ Sơ';

  @override
  String get palmImageRequired => 'Cần Có Ảnh Chỉ Tay';

  @override
  String profileRequiredMessage(Object feature) {
    return 'Vui lòng hoàn thiện hồ sơ\nđể xem $feature.';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return 'Vui lòng tải ảnh chỉ tay lên\nđể truy cập $feature.';
  }

  @override
  String get goToProfileSettings => 'Đi Đến Cài Đặt Hồ Sơ';

  @override
  String get dateSelection => 'Chọn Ngày';

  @override
  String get monthSelection => 'Chọn Tháng';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String get today => 'Hôm nay';

  @override
  String get tomorrow => 'Ngày mai';

  @override
  String get lastMonth => 'Tháng trước';

  @override
  String get thisMonth => 'Tháng này';

  @override
  String get nextMonth => 'Tháng sau';

  @override
  String get biorhythmChart => 'Biểu Đồ Nhịp Sinh Học';

  @override
  String get biorhythmDetails => 'Chi Tiết Nhịp Sinh Học';

  @override
  String get todaysAdvice => 'Lời Khuyên Hôm Nay';

  @override
  String get physicalRhythm => 'Nhịp Thể Chất';

  @override
  String get emotionalRhythm => 'Nhịp Cảm Xúc';

  @override
  String get intellectualRhythm => 'Nhịp Trí Tuệ';

  @override
  String get physical => 'Thể chất';

  @override
  String get emotional => 'Cảm xúc';

  @override
  String get intellectual => 'Trí tuệ';

  @override
  String get physicalDescription => 'Sức bền, Sức khỏe, Thể lực';

  @override
  String get emotionalDescription => 'Tâm trạng, Cảm xúc, Sáng tạo';

  @override
  String get intellectualDescription => 'Tư duy, Tập trung, Học hỏi';

  @override
  String get high => 'Cao';

  @override
  String get medium => 'Trung bình';

  @override
  String get low => 'Thấp';

  @override
  String get fortuneResult => 'Kết Quả Vận Mệnh';

  @override
  String get fortuneDisclaimer => '* Chỉ mang tính giải trí và tham khảo.';

  @override
  String get share => 'Chia sẻ';

  @override
  String get refresh => 'Làm mới';

  @override
  String get send => 'Gửi';

  @override
  String get close => 'Đóng';

  @override
  String get profile => 'Hồ sơ';

  @override
  String get viewFortune => 'Xem Vận Mệnh';

  @override
  String get chineseName => 'Tên Hán Tự';

  @override
  String get chineseNameOptional => 'Tên Hán Tự (Tùy chọn)';

  @override
  String get chineseNameHint => 'VD: 金英熙';

  @override
  String get chineseNameHelper => 'Nhập tên Hán tự để phân tích Ngũ Hành';

  @override
  String get nameLabel => 'Tên';

  @override
  String get ageLabel => 'Tuổi';

  @override
  String get genderLabel => 'Giới tính';

  @override
  String get zodiacSignLabel => 'Cung Hoàng Đạo';

  @override
  String get chineseZodiacLabel => 'Con Giáp';

  @override
  String get dailyFortune => 'Vận Mệnh Hôm Nay';

  @override
  String get analysisInterrupted => 'Phân Tích Bị Gián Đoạn';

  @override
  String get analysisInterruptedMessage =>
      'Đang đọc vận mệnh của bạn.\nBạn có muốn dừng và thoát không?';

  @override
  String get continueAnalysis => 'Tiếp Tục Phân Tích';

  @override
  String get stopAndExit => 'Dừng và Thoát';

  @override
  String estimatedTime(Object seconds) {
    return 'Thời gian ước tính: khoảng $seconds giây';
  }

  @override
  String get almostDone => 'Sắp xong rồi...';

  @override
  String get couplePalmCompatibilityAnalysis => 'Xem Hợp Chỉ Tay Đôi';

  @override
  String get adSkippedCompatibilityMessage =>
      'Bạn cần xem quảng cáo để phân tích hợp tuổi. Vui lòng nhấn nút lần nữa.';

  @override
  String get adLoadingCompatibilityMessage =>
      'Đang tải quảng cáo. Vui lòng thử phân tích hợp tuổi lại sau giây lát.';

  @override
  String get biorhythmAllHigh =>
      'Tất cả nhịp đều ở đỉnh cao! Thời điểm hoàn hảo để đưa ra quyết định quan trọng hoặc bắt đầu thử thách mới.';

  @override
  String get biorhythmAllLow =>
      'Tất cả nhịp đều thấp. Hãy tập trung nghỉ ngơi và nạp lại năng lượng hôm nay.';

  @override
  String get biorhythmPhysicalHigh =>
      'Nhịp thể chất đang mạnh. Thời điểm tốt để tập thể dục hoặc làm việc năng động.';

  @override
  String get biorhythmEmotionalHigh =>
      'Nhịp cảm xúc đang tốt. Hãy tập trung vào hoạt động sáng tạo hoặc giao tiếp.';

  @override
  String get biorhythmIntellectualHigh =>
      'Nhịp trí tuệ đang tuyệt vời. Ngày tốt để học tập hoặc giải quyết vấn đề phức tạp.';

  @override
  String get biorhythmStable =>
      'Hôm nay trạng thái ổn định. Hãy duy trì hoạt động thường ngày và giữ cân bằng.';

  @override
  String profileInfoTitle(Object name) {
    return 'Thông tin của $name';
  }

  @override
  String get sajuAnalysisTitle => 'Xem Tứ Trụ';

  @override
  String get sajuAnalysisDescription =>
      'AI tạo kết quả Tứ Trụ từ ngày giờ sinh.\nNhập tên Hán tự để thêm phân tích Ngũ Hành.';

  @override
  String get sajuProfileRequiredMessage =>
      'Hoàn thiện hồ sơ để xem kết quả Tứ Trụ.';

  @override
  String get viewSajuFortune => 'Xem Kết Quả Tứ Trụ';

  @override
  String get analyzingSaju => 'Đang tạo kết quả Tứ Trụ...';

  @override
  String get sajuResultTitle => 'Kết Quả Tứ Trụ';

  @override
  String get adSkippedSajuMessage =>
      'Vui lòng xem quảng cáo để xem kết quả Tứ Trụ.';

  @override
  String fortuneGenerationError(Object error) {
    return 'Lỗi tạo vận mệnh: $error';
  }

  @override
  String get shareSajuTitle => 'Kết Quả Tứ Trụ Của Tôi';

  @override
  String get shareAppFooter => '- Fortella Xem Vận Mệnh';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return 'Vận mệnh hôm nay của $name ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return 'Vận mệnh $month của $name';
  }

  @override
  String get myProfile => 'Hồ Sơ Của Tôi';

  @override
  String get partnerProfile => 'Đối Tác';

  @override
  String get profileRequiredTitle => 'Cần Thông Tin Hồ Sơ';

  @override
  String get destinyMatch => 'Kết Duyên';

  @override
  String get findDestinyMatch => 'Tìm Người Hợp Duyên';

  @override
  String get chatList => 'Danh Sách Trò Chuyện';

  @override
  String get searchingDestiny => 'Đang tìm người hợp duyên...';

  @override
  String get noMatchesFound => 'Không tìm thấy kết quả phù hợp';

  @override
  String get tryAgainLater => 'Vui lòng thử lại sau';

  @override
  String get completeProfileFirst => 'Vui lòng hoàn thiện hồ sơ trước';

  @override
  String get profileRequiredInfoMatching =>
      'Cần có tên, ngày sinh, giờ sinh\nvà giới tính.';

  @override
  String get goBack => 'Quay Lại';

  @override
  String get compatibilityAnalysis => 'Kết Quả Hợp Tuổi';

  @override
  String get matchRequest => 'Yêu Cầu Ghép Đôi';

  @override
  String matchRequestSent(Object name) {
    return 'Đã gửi yêu cầu ghép đôi tới $name!';
  }

  @override
  String get matchRequestFailed =>
      'Gửi yêu cầu ghép đôi thất bại. Vui lòng thử lại.';

  @override
  String get errorOccurred => 'Đã xảy ra lỗi';

  @override
  String get retry => 'Thử lại';

  @override
  String get zodiacCompatibility => 'Cung Hoàng Đạo';

  @override
  String get chineseZodiacCompatibility => 'Con Giáp';

  @override
  String get sajuCompatibility => 'Tứ Trụ';

  @override
  String get ageCompatibility => 'Tuổi';

  @override
  String compatibilityAnalysisFor(Object name) {
    return 'Hợp tuổi với $name';
  }

  @override
  String get sajuBasedCompatibility => 'Hợp tuổi theo Tứ Trụ';

  @override
  String get totalAdvice => 'Lời Khuyên Tổng Hợp';

  @override
  String get perfectMatch => 'Thiên Duyên';

  @override
  String get goodMatch => 'Rất Hợp';

  @override
  String get averageMatch => 'Trung Bình';

  @override
  String get needsEffort => 'Cần Cố Gắng';

  @override
  String get notCompatible => 'Không Hợp';

  @override
  String bornInYear(Object year) {
    return 'Sinh năm $year';
  }

  @override
  String points(Object score) {
    return '$score điểm';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max điểm';
  }

  @override
  String get me => 'Tôi';

  @override
  String get partner => 'Đối tác';

  @override
  String get cannotAnalyze => 'Không thể phân tích';

  @override
  String get sajuFourPillars => 'Tứ Trụ (四柱) Mệnh Lý';

  @override
  String get dayPillar => 'Trụ Ngày';

  @override
  String get yearPillar => 'Trụ Năm';

  @override
  String get monthPillar => 'Trụ Tháng';

  @override
  String get hourPillar => 'Trụ Giờ';

  @override
  String get spouseDestiny => 'Duyên phu thê';

  @override
  String get ancestorDestiny => 'Gốc gia đình';

  @override
  String get parentDestiny => 'Tuổi thơ & giáo dục';

  @override
  String get childDestiny => 'Vận hậu vận';

  @override
  String get zodiacCompatibilityTitle => 'Hợp Cung Hoàng Đạo';

  @override
  String get chineseZodiacCompatibilityTitle => 'Hợp Con Giáp';

  @override
  String get ageCompatibilityTitle => 'Phân Tích Tuổi Tác';

  @override
  String get heavenlyStem => 'Thiên Can';

  @override
  String get earthlyBranch => 'Địa Chi';

  @override
  String get analyzingSajuInfo => 'Đang phân tích thông tin ngày giờ sinh...';

  @override
  String get loadingDetailInfo => 'Đang tải thông tin chi tiết...';

  @override
  String get gradeDescriptionPerfect =>
      'Độ hợp rất cao. Hai bạn bổ trợ nhau rất tốt.';

  @override
  String get gradeDescriptionGood =>
      'Độ hợp cao. Hai bạn có nhiều điểm tương đồng.';

  @override
  String get gradeDescriptionAverage =>
      'Độ hợp trung bình. Cố gắng sẽ xây dựng được mối quan hệ tốt đẹp.';

  @override
  String get gradeDescriptionChallenge =>
      'Tổ hợp thử thách. Cần nỗ lực để hiểu nhau hơn.';

  @override
  String get gradeDescriptionDifficult =>
      'Xu hướng xung khắc. Thấu hiểu và kiên nhẫn sẽ giúp ích.';

  @override
  String get advicePerfect =>
      'Độ hợp rất cao. Phát huy điểm mạnh của nhau để giữ vững mối quan hệ.';

  @override
  String get adviceGood =>
      'Độ hợp tốt. Giao tiếp cởi mở giúp hiểu nhau sâu hơn.';

  @override
  String get adviceAverage =>
      'Độ hợp trung bình. Tôn trọng sự khác biệt giúp mối quan hệ phát triển.';

  @override
  String get adviceChallenge =>
      'Tổ hợp có thử thách nhưng không phải không thể. Hiểu sự khác biệt là chìa khóa.';

  @override
  String get adviceDifficult =>
      'Tổ hợp thử thách. Kiên nhẫn và chăm sóc sẽ gắn kết mối quan hệ bền chặt hơn.';

  @override
  String get bornYear => 'sinh';

  @override
  String get findDestinyMatchDescription => 'Tìm người hợp duyên với bạn';

  @override
  String get chatListDescription => 'Trò chuyện với người đã ghép đôi';

  @override
  String get chineseZodiacSuffix => '';

  @override
  String get genderMale => 'Nam';

  @override
  String get genderFemale => 'Nữ';

  @override
  String get countryLabel => 'Quốc gia';

  @override
  String get selectCountry => 'Chọn quốc gia';

  @override
  String get countrySouthKorea => 'Hàn Quốc';

  @override
  String get countryUSA => 'Mỹ';

  @override
  String get countryChina => 'Trung Quốc';

  @override
  String get countryJapan => 'Nhật Bản';

  @override
  String get countryUK => 'Anh';

  @override
  String get countryFrance => 'Pháp';

  @override
  String get countryGermany => 'Đức';

  @override
  String get countryCanada => 'Canada';

  @override
  String get countryAustralia => 'Úc';

  @override
  String get countryTaiwan => 'Đài Loan';

  @override
  String get countryHongKong => 'Hồng Kông';

  @override
  String get countrySingapore => 'Singapore';

  @override
  String get countryThailand => 'Thái Lan';

  @override
  String get countryVietnam => 'Việt Nam';

  @override
  String get countryOther => 'Khác';

  @override
  String get elementFire => 'Hỏa';

  @override
  String get elementEarth => 'Thổ';

  @override
  String get elementAir => 'Phong';

  @override
  String get elementWater => 'Thủy';

  @override
  String get elementUnknown => 'Không rõ';

  @override
  String get relationSameElement => 'Cùng nguyên tố (Rất hợp)';

  @override
  String get relationCompatible => 'Tương sinh';

  @override
  String get relationConflicting => 'Tương khắc';

  @override
  String get relationNeutral => 'Trung hòa';

  @override
  String get relationCannotAnalyze => 'Không thể phân tích';

  @override
  String zodiacDescSameElement(Object element) {
    return 'Cả hai cùng thuộc nguyên tố $element, tính cách và giá trị rất tương đồng. Hai bạn dễ dàng kết nối sâu sắc và hiểu nhau theo bản năng.';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementA và $elementB bổ trợ cho nhau. Hai bạn có thể phát huy điểm mạnh và bù đắp những thiếu sót.';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementA và $elementB có thể xung đột. Sự khác biệt có thể gây mâu thuẫn, nhưng cố gắng sẽ tìm được sự cân bằng.';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementA và $elementB có mối quan hệ trung hòa. Không quá tốt cũng không quá xấu, mối quan hệ phát triển nhờ nỗ lực chung.';
  }

  @override
  String get zodiacDescNoInfo =>
      'Thông tin cung hoàng đạo không đủ để phân tích chính xác.';

  @override
  String get noInfo => 'Không có thông tin';

  @override
  String get chineseZodiacRelationSamhap => 'Tam Hợp';

  @override
  String get chineseZodiacRelationYukhap => 'Lục Hợp';

  @override
  String get chineseZodiacRelationSangchung => 'Có Thể Xung';

  @override
  String get chineseZodiacRelationNormal => 'Bình Thường';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA và $zodiacB nằm trong nhóm tam hợp. Năng lượng hài hòa và tạo sức mạnh cộng hưởng.';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA và $zodiacB nằm trong nhóm lục hợp, dễ dàng gắn kết và thân thiết.';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA và $zodiacB có thể có xu hướng xung khắc. Thấu hiểu và quan tâm lẫn nhau vẫn có thể xây dựng mối quan hệ tốt.';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA và $zodiacB có mối quan hệ bình thường. Cùng nỗ lực sẽ xây dựng được mối quan hệ tốt đẹp.';
  }

  @override
  String get chineseZodiacDescNoInfo =>
      'Thông tin con giáp không đủ để phân tích chính xác.';

  @override
  String get ageRelationPeers => 'Cùng trang lứa (Lý tưởng)';

  @override
  String get ageRelationModerate => 'Chênh lệch vừa phải';

  @override
  String get ageRelationSomeDiff => 'Có chênh lệch';

  @override
  String get ageRelationLargeDiff => 'Chênh lệch lớn';

  @override
  String ageDescPeers(Object diff) {
    return 'Chênh lệch $diff tuổi - khá đồng trang lứa. Cùng thế hệ nên dễ chia sẻ văn hóa, giá trị quan và xây dựng mối quan hệ bình đẳng.';
  }

  @override
  String ageDescModerate(Object diff) {
    return 'Chênh lệch $diff tuổi là khoảng cách hợp lý. Có thể chia sẻ trải nghiệm khác nhau mà không quá chênh thế hệ.';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return 'Chênh lệch $diff tuổi. Có thể cảm nhận khoảng cách thế hệ, nhưng góc nhìn khác biệt mang lại sự mới mẻ cho mối quan hệ.';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return 'Chênh lệch $diff tuổi khá lớn. Có thể khác biệt về giá trị thế hệ, nhưng tôn trọng và thấu hiểu lẫn nhau sẽ vượt qua được.';
  }

  @override
  String get ageDescNoInfo =>
      'Thông tin tuổi tác không đủ để phân tích chính xác.';

  @override
  String ageYearsOld(Object age) {
    return '$age tuổi';
  }

  @override
  String get sajuDescExcellent =>
      'Tứ Trụ rất hợp nhau. Năng lượng hài hòa, mối quan hệ bền vững.';

  @override
  String get sajuDescGood =>
      'Tứ Trụ khá hợp. Cố gắng sẽ xây dựng được mối quan hệ bền chặt.';

  @override
  String get sajuDescAverage =>
      'Tứ Trụ ở mức trung bình. Quan trọng là thừa nhận sự khác biệt.';

  @override
  String get sajuDescChallenging =>
      'Tứ Trụ là tổ hợp thử thách. Nhưng đây chỉ là tham khảo - tình yêu và nỗ lực vượt qua tất cả.';

  @override
  String get sajuDescNoInfo =>
      'Thông tin Tứ Trụ không đủ để phân tích chính xác.';

  @override
  String get pillarDayImportance =>
      'Trụ Ngày đại diện cho bản chất và duyên phu thê.';

  @override
  String get pillarYearImportance =>
      'Trụ Năm đại diện cho gốc gia đình và môi trường thuở nhỏ.';

  @override
  String get pillarMonthImportance =>
      'Trụ Tháng đại diện cho sự trưởng thành và giai đoạn đầu đời.';

  @override
  String get pillarHourImportance => 'Trụ Giờ đại diện cho vận hậu vận.';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillar rất hợp nhau! Cả Thiên Can và Địa Chi đều hài hòa. $importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillar khá tốt. $importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillar có một số xung khắc. $importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillar có xung khắc cần lưu ý. Nhưng có thể vượt qua bằng nỗ lực. $importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return 'Thông tin $pillar không đủ. $importance';
  }

  @override
  String get stemRelationHap => 'Thiên Can hợp - Hấp dẫn lẫn nhau';

  @override
  String get stemRelationChung => 'Thiên Can xung - Xung đột';

  @override
  String get stemRelationNormal => 'Quan hệ bình thường';

  @override
  String get branchRelationHap => 'Địa Chi hợp - Hài hòa';

  @override
  String get branchRelationChung => 'Địa Chi xung - Xung đột';

  @override
  String get branchRelationNormal => 'Quan hệ bình thường';

  @override
  String get matchRequests => 'Yêu Cầu Ghép Đôi';

  @override
  String get matchRequestsDescription => 'Kiểm tra yêu cầu ghép đôi đã nhận';

  @override
  String get noMatchRequests => 'Chưa nhận được yêu cầu ghép đôi nào';

  @override
  String matchRequestFrom(Object name) {
    return '$name đã gửi yêu cầu ghép đôi cho bạn';
  }

  @override
  String get viewProfile => 'Xem Hồ Sơ';

  @override
  String get acceptMatch => 'Chấp Nhận';

  @override
  String get rejectMatch => 'Từ Chối';

  @override
  String get matchAccepted => 'Đã chấp nhận yêu cầu ghép đôi';

  @override
  String get matchRejected => 'Đã từ chối yêu cầu ghép đôi';

  @override
  String get matchActionFailed => 'Thao tác thất bại. Vui lòng thử lại';

  @override
  String get userProfile => 'Hồ Sơ';

  @override
  String get basicInfo => 'Thông Tin Cơ Bản';

  @override
  String get requestedAt => 'Thời gian yêu cầu';

  @override
  String get noProfileData => 'Không có dữ liệu hồ sơ';

  @override
  String get acceptedMatches => 'Đã Được Chấp Nhận';

  @override
  String get acceptedMatchesDescription =>
      'Những người đã chấp nhận yêu cầu của bạn';

  @override
  String get noAcceptedMatches => 'Chưa có ghép đôi được chấp nhận';

  @override
  String matchAcceptedBy(Object name) {
    return '$name đã chấp nhận yêu cầu ghép đôi của bạn';
  }

  @override
  String get acceptedAt => 'Thời gian chấp nhận';

  @override
  String get incomingRequests => 'Đã nhận';

  @override
  String get acceptedNotifications => 'Đã chấp nhận';

  @override
  String get tabHome => 'Trang chủ';

  @override
  String get tabReadings => 'Vận mệnh';

  @override
  String get tabMatching => 'Ghép đôi';

  @override
  String get tabChat => 'Trò chuyện';

  @override
  String get tabProfile => 'Hồ sơ';

  @override
  String get readingsHubTitle => 'Menu Vận Mệnh';

  @override
  String get readingsSectionTitle => 'Menu';

  @override
  String get dailyInsightsTitle => 'Vận Mệnh Hằng Ngày';

  @override
  String get relationshipInsightsTitle => 'Hợp Tuổi';

  @override
  String get connectSectionTitle => 'Kết Nối';

  @override
  String get homeGreetingTitle => 'Xin chào';

  @override
  String get homeGreetingSubtitle => 'Xem vận mệnh hôm nay của bạn.';

  @override
  String get startInsight => 'Xem Vận Mệnh';

  @override
  String get noActiveChats => 'Chưa có cuộc trò chuyện nào';

  @override
  String get chatStartPrompt => 'Bắt đầu trò chuyện';

  @override
  String get chatInputHint => 'Nhập tin nhắn...';

  @override
  String get handInsightTitle => 'Xem Chỉ Tay';

  @override
  String get handInsightSubtitle =>
      'Chụp lòng bàn tay để AI đọc đường chỉ tay cho bạn.';

  @override
  String get handInsightCaptureTitle => 'Chụp Ảnh Bàn Tay';

  @override
  String get handInsightCaptureHint => 'Chụp rõ nét, đủ sáng lòng bàn tay.';

  @override
  String get handInsightSideTitle => 'Chọn Tay';

  @override
  String get handInsightAnalyze => 'Xem Chỉ Tay';

  @override
  String get handInsightResultTitle => 'Báo Cáo Xem Chỉ Tay';

  @override
  String get handInsightEducationNote =>
      'Hình minh họa dựa trên cấu trúc tay nhìn thấy và tham khảo văn hóa. Không dự đoán tương lai.';

  @override
  String get handInsightSummaryTitle => 'Tóm Tắt';

  @override
  String get handInsightExploreTitle => 'Khám Phá Các Đường';

  @override
  String get handInsightDetailTitle => 'Chi Tiết Đường Chỉ';

  @override
  String get lineCardAnatomyTitle => 'Giải Phẫu';

  @override
  String get lineCardHistoryTitle => 'Lịch Sử & Văn Hóa';

  @override
  String get lineCardPracticeTitle => 'Bài Tập Suy Ngẫm';

  @override
  String get summaryCard1Title => 'Quan Sát Tổng Thể';

  @override
  String get summaryCard1Body =>
      'Quan sát hình dạng bàn tay, kết cấu da và các nếp gấp chính trước khi đọc chi tiết.';

  @override
  String get summaryCard2Title => 'Sự Khác Biệt Đường Chỉ';

  @override
  String get summaryCard2Body =>
      'Độ sâu và liên tục của đường chỉ tay thay đổi tự nhiên, thường phản ánh vận động, công việc và thói quen.';

  @override
  String get summaryCard3Title => 'Ngữ Cảnh Quan Trọng';

  @override
  String get summaryCard3Body =>
      'Cách diễn giải khác nhau theo vùng miền và thời đại; hãy xem chúng như câu chuyện, không phải sự thật.';

  @override
  String get summaryCard4Title => 'Tự Suy Ngẫm';

  @override
  String get summaryCard4Body =>
      'Dùng hình minh họa để suy ngẫm về thói quen, căng thẳng và phong cách giao tiếp.';

  @override
  String get summaryCard5Title => 'Chăm Sóc & Nhận Thức';

  @override
  String get summaryCard5Body =>
      'Nếu bạn thấy kích ứng hoặc đau, hãy ưu tiên chăm sóc và tham khảo chuyên gia khi cần.';

  @override
  String get lineLifeTitle => 'Đường Sinh Mệnh';

  @override
  String get lineLifeSummary =>
      'Đường cong nổi bật gần ngón cái. Thường được dùng để nói về sức sống trong xem tay.';

  @override
  String get lifeAnatomyBody =>
      'Đường này theo nếp gấp tự nhiên do chuyển động ngón cái và cầm nắm.';

  @override
  String get lifeHistoryBody =>
      'Nhiều truyền thống gắn nó với sức sống; quan điểm hiện đại coi đây là kể chuyện mang tính biểu tượng.';

  @override
  String get lifePracticeBody =>
      'Kiểm tra nghỉ ngơi, vận động và thói quen hỗ trợ năng lượng ổn định.';

  @override
  String get lineHeadTitle => 'Đường Trí Tuệ';

  @override
  String get lineHeadSummary =>
      'Đường ngang giữa lòng bàn tay. Gắn liền với phong cách tư duy theo văn hóa.';

  @override
  String get headAnatomyBody =>
      'Hình thành do co duỗi lòng bàn tay lặp lại, đặc biệt khi cầm nắm.';

  @override
  String get headHistoryBody =>
      'Được dùng trong văn bản cổ điển để bàn về sự tập trung và phong cách tư duy.';

  @override
  String get headPracticeBody =>
      'Suy nghĩ về cách bạn học tốt nhất và nơi cần sự rõ ràng hay hệ thống.';

  @override
  String get lineHeartTitle => 'Đường Tình Cảm';

  @override
  String get lineHeartSummary =>
      'Đường phía trên dưới các ngón tay. Thường gắn với cảm xúc trong truyền thống dân gian.';

  @override
  String get heartAnatomyBody =>
      'Nếp gấp hình thành do co ngón tay và lực căng lòng bàn tay gần gốc ngón.';

  @override
  String get heartHistoryBody =>
      'Xuất hiện trong nhiều truyền thống như biểu tượng của sự đồng cảm và kết nối.';

  @override
  String get heartPracticeBody =>
      'Suy ngẫm về những khoảnh khắc kết nối gần đây và ranh giới trong các mối quan hệ.';

  @override
  String get lineFateTitle => 'Đường Vận Mệnh';

  @override
  String get lineFateSummary =>
      'Đường dọc từ gốc lòng bàn tay lên. Gắn với phương hướng cuộc đời trong các câu chuyện.';

  @override
  String get fateAnatomyBody =>
      'Không phải ai cũng có nếp gấp dọc rõ ràng; sự khác biệt là bình thường.';

  @override
  String get fateHistoryBody =>
      'Một số truyền thống giải thích nó liên quan đến công việc hoặc mục đích, số khác bỏ qua.';

  @override
  String get fatePracticeBody =>
      'Nghĩ về các dự án dài hạn và cách bạn đo lường tiến bộ.';

  @override
  String get lineSunTitle => 'Đường Thái Dương';

  @override
  String get lineSunSummary =>
      'Đường dưới ngón áp út, gắn với sự thể hiện và sáng tạo trong truyền thuyết.';

  @override
  String get sunAnatomyBody =>
      'Các nếp gấp tinh tế có thể xuất hiện ở đây do chuyển động ngón tay lặp lại.';

  @override
  String get sunHistoryBody =>
      'Thường được mô tả như dấu hiệu được công nhận hoặc nghệ thuật trong sách cổ.';

  @override
  String get sunPracticeBody =>
      'Ghi nhận nơi bạn cảm thấy thể hiện bản thân tốt nhất và điều gì nuôi dưỡng sự tự tin.';

  @override
  String get lineHealthTitle => 'Đường Sức Khỏe';

  @override
  String get lineHealthSummary =>
      'Đường chéo hướng ngón út. Cần diễn giải thận trọng.';

  @override
  String get healthAnatomyBody =>
      'Có thể phản ánh lực căng cơ và áp lực lòng bàn tay theo thói quen.';

  @override
  String get healthHistoryBody =>
      'Một số nền văn hóa gắn nó với sức khỏe; quan điểm hiện đại tránh nhận định y khoa.';

  @override
  String get healthPracticeBody =>
      'Dùng nó như gợi nhắc để kiểm tra căng thẳng, giấc ngủ và uống nước.';

  @override
  String get lineMarriageTitle => 'Đường Hôn Nhân';

  @override
  String get lineMarriageSummary =>
      'Những đường ngắn ở rìa ngoài dưới ngón út.';

  @override
  String get marriageAnatomyBody =>
      'Nếp gấp nhỏ từ da gấp lại gần cạnh lòng bàn tay.';

  @override
  String get marriageHistoryBody =>
      'Lịch sử gắn với thời điểm kết đôi, nay được xem mang tính biểu tượng.';

  @override
  String get marriagePracticeBody =>
      'Suy ngẫm về cách bạn giao tiếp nhu cầu và cam kết.';

  @override
  String get lineTravelTitle => 'Đường Du Lịch';

  @override
  String get lineTravelSummary =>
      'Những đường ngắn ở phần dưới rìa ngoài lòng bàn tay.';

  @override
  String get travelAnatomyBody =>
      'Nếp gấp tạo bởi xoay cổ tay và duỗi lòng bàn tay.';

  @override
  String get travelHistoryBody =>
      'Truyền thuyết dân gian gắn chúng với sự di chuyển và thay đổi cuộc sống.';

  @override
  String get travelPracticeBody =>
      'Suy nghĩ về cách môi trường mới ảnh hưởng đến năng lượng và góc nhìn của bạn.';

  @override
  String get lineIntuitionTitle => 'Đường Trực Giác';

  @override
  String get lineIntuitionSummary =>
      'Đường cong dọc theo rìa ngoài lòng bàn tay, gắn với sự nhạy cảm.';

  @override
  String get intuitionAnatomyBody =>
      'Thường là nếp gấp mịn do thói quen đặt tay.';

  @override
  String get intuitionHistoryBody =>
      'Được dùng để mô tả trực giác trong một số truyền thống, vắng mặt ở những truyền thống khác.';

  @override
  String get intuitionPracticeBody =>
      'Để ý cách bạn nắm bắt các tín hiệu tinh tế và khi nào cần kiểm chứng.';

  @override
  String get handInsightTapHint =>
      'Chạm vào một đường hoặc nhãn để xem chi tiết.';

  @override
  String get insightHeroTitle => 'Vận Mệnh Cá Nhân Của Bạn';

  @override
  String get insightHeroDescription =>
      'AI đọc vận mệnh từ hồ sơ và ảnh chỉ tay của bạn.';

  @override
  String handInsightAnalysisError(Object error) {
    return 'Lỗi xem chỉ tay: $error';
  }

  @override
  String get overviewTitle => 'Tổng Quan';

  @override
  String get scoreExcellent => 'Xuất Sắc';

  @override
  String get scoreVeryGood => 'Rất Tốt';

  @override
  String get scoreGood => 'Tốt';

  @override
  String get scoreFair => 'Khá';

  @override
  String get scoreNeedsAttention => 'Cần Lưu Ý';

  @override
  String get viewOtherRecommendations => 'Xem gợi ý khác';

  @override
  String get tabExplore => 'Vận mệnh';

  @override
  String get tabMyReports => 'Báo cáo';

  @override
  String get exploreTitle => 'Menu Vận Mệnh';

  @override
  String get exploreAiAnalysis => 'Vận Mệnh AI';

  @override
  String get exploreDailyInsights => 'Vận Mệnh Hằng Ngày';

  @override
  String get myReportsTitle => 'Lịch Sử Của Tôi';

  @override
  String get myReportsEmpty => 'Chưa có kết quả nào được lưu';

  @override
  String get myReportsEmptyHint => 'Kết quả xem vận mệnh sẽ được lưu tại đây';

  @override
  String get myReportsViewAll => 'Xem Tất Cả';

  @override
  String get myReportsRecent => 'Kết Quả Gần Đây';

  @override
  String get myReportsDelete => 'Xóa';

  @override
  String get myReportsDeleteConfirm => 'Xóa kết quả này?';

  @override
  String get myReportsDeleteDone => 'Đã xóa kết quả';

  @override
  String get myReportsClearAll => 'Xóa Tất Cả';

  @override
  String get myReportsClearConfirm => 'Xóa tất cả kết quả?';

  @override
  String get myReportsSettings => 'Cài đặt';

  @override
  String get reportTypePalm => 'Chỉ tay';

  @override
  String get reportTypeCouple => 'Hợp tuổi';

  @override
  String get reportTypeSaju => 'Tứ Trụ';

  @override
  String get reportTypeToday => 'Vận mệnh hôm nay';

  @override
  String get reportTypeMonthly => 'Vận mệnh tháng';

  @override
  String get reportTypeBiorhythm => 'Nhịp sinh học';

  @override
  String get featureNew => 'MỚI';

  @override
  String get exploreStartAnalysis => 'Xem Vận Mệnh';

  @override
  String get onboardingTitle1 => 'Xem Vận Mệnh Bằng AI';

  @override
  String get onboardingDesc1 =>
      'Từ Tứ Trụ đến xem chỉ tay và nhịp sinh học,\nAI đọc vận mệnh cho bạn';

  @override
  String get onboardingTitle2 => 'Vận Mệnh Cá Nhân Mỗi Ngày';

  @override
  String get onboardingDesc2 =>
      'Thiết lập hồ sơ để nhận\nvận mệnh cá nhân hàng ngày';

  @override
  String get onboardingTitle3 => 'Bắt Đầu Ngay';

  @override
  String get onboardingDesc3 => 'Xem vận mệnh miễn phí\nvà lưu lại kết quả';

  @override
  String get onboardingSetupProfile => 'Thiết Lập Hồ Sơ';

  @override
  String get onboardingSkip => 'Để Sau';

  @override
  String get onboardingNext => 'Tiếp Theo';

  @override
  String get tarotReading => 'Bài Tarot';

  @override
  String get tarotDescription =>
      'AI rút và giải nghĩa lá bài Tarot cho riêng bạn';

  @override
  String get tarotInstruction =>
      'Chọn kiểu trải bài và nhập câu hỏi (tùy chọn)\nđể AI rút bài Tarot cho bạn';

  @override
  String get selectSpread => 'Chọn Kiểu Trải Bài';

  @override
  String get threeCardSpread => 'Ba Lá (Quá khứ · Hiện tại · Tương lai)';

  @override
  String get fiveCardSpread =>
      'Năm Lá (Tình huống · Trở ngại · Lời khuyên · Kết quả · Tiềm năng)';

  @override
  String get celticCrossSpread => 'Chữ Thập Celtic (10 lá - giải toàn diện)';

  @override
  String get tarotQuestion => 'Câu hỏi (tùy chọn)';

  @override
  String get tarotQuestionHint => 'Nhập điều bạn đang suy nghĩ';

  @override
  String get startTarotReading => 'Rút Bài';

  @override
  String get generatingTarot => 'Đang rút bài Tarot cho bạn...';

  @override
  String get tarotAdRequired =>
      'Vui lòng xem một video ngắn\nđể mở khóa bài Tarot';

  @override
  String get tarotDisclaimer =>
      'Tarot AI chỉ mang tính giải trí và tự suy ngẫm,\nkhông thay thế tư vấn chuyên nghiệp';

  @override
  String shareTarotTitle(String name, String date) {
    return 'Bài Tarot của $name ($date)';
  }

  @override
  String get tabTarot => 'Tarot';

  @override
  String get tabMy => 'Của tôi';

  @override
  String get quickAccess => 'Truy cập nhanh';

  @override
  String get reportTypeFace => 'Nhân tướng';

  @override
  String get faceReadingTitle => 'Nhân Tướng Học';

  @override
  String get faceReadingDesc => 'AI phân tích khuôn mặt để đọc vận mệnh';

  @override
  String get analyzingFaceReading => 'Đang phân tích nhân tướng...';

  @override
  String get faceAdRequired =>
      'Xem quảng cáo để sử dụng phân tích nhân tướng.\nVui lòng thử lại.';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return 'Nhân tướng của $name ($date)';
  }

  @override
  String get analyzeFaceReading => 'Phân tích nhân tướng';

  @override
  String get lockedContent => 'Nội dung này đã bị khóa';

  @override
  String get unlockFullReport => 'Mở khóa báo cáo đầy đủ';

  @override
  String get watchAdForSummary => 'Xem quảng cáo để xem tóm tắt';

  @override
  String get curiosityHook => 'Bạn muốn xem phân tích đầy đủ?';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get clearAllData => 'Xóa tất cả dữ liệu';

  @override
  String get clearAllDataConfirm =>
      'Xóa tất cả dữ liệu đã lưu? Không thể hoàn tác.';

  @override
  String get dataCleared => 'Đã xóa tất cả dữ liệu';

  @override
  String get creditBalance => 'Số dư tín dụng';

  @override
  String creditCount(int count) {
    return '$count';
  }

  @override
  String get creditNeeded => 'Cần tín dụng';

  @override
  String get creditNeededDesc => 'Mỗi lần phân tích cần 1 tín dụng';

  @override
  String get creditPack5 => '5 tín dụng';

  @override
  String get creditPack15 => '15 tín dụng';

  @override
  String get creditPack30 => '30 tín dụng';

  @override
  String get creditWatchAd => 'Xem quảng cáo nhận tín dụng miễn phí';

  @override
  String creditUsed(int remaining) {
    return 'Đã dùng 1 tín dụng (còn lại: $remaining)';
  }

  @override
  String get signInTitle => 'Chào mừng đến Fortella';

  @override
  String get signInSubtitle =>
      'Đăng nhập để đồng bộ tín dụng giữa các thiết bị';

  @override
  String get signInWithApple => 'Đăng nhập bằng Apple';

  @override
  String get signInWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get continueWithoutAccount => 'Tiếp tục không cần tài khoản';

  @override
  String get accountSettings => 'Tài khoản';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signOutConfirm =>
      'Bạn có chắc muốn đăng xuất? Sẽ chuyển sang tài khoản ẩn danh.';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountConfirm =>
      'Bạn có chắc muốn xóa tài khoản? Tất cả dữ liệu đám mây sẽ bị xóa vĩnh viễn.';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String get privacyPolicyContent =>
      'Chính sách bảo mật\n\n1. Thông tin thu thập\nMã định danh đăng nhập mạng xã hội (ID)\n\n2. Mục đích\nXác định người dùng và quản lý tín dụng\n\n3. Thời gian lưu trữ\nXóa ngay khi xóa tài khoản\n\n4. Chia sẻ với bên thứ ba\nKhông\n\n5. Liên hệ\ncontact@fortella.app';

  @override
  String get accountLinked => 'Tài khoản đã được liên kết';

  @override
  String get linkAccount => 'Liên kết tài khoản';

  @override
  String get streakTitle => 'Chuỗi điểm danh';

  @override
  String streakDays(int count) {
    return 'Điểm danh $count ngày liên tục';
  }

  @override
  String get streakReward =>
      'Điểm danh 3 ngày liên tục để nhận 1 tín dụng miễn phí';

  @override
  String get streakCongrats => 'Nhận thưởng!';

  @override
  String get streakRewardReceived =>
      'Bạn đã nhận 1 tín dụng miễn phí từ chuỗi điểm danh!';

  @override
  String get dailyCheckIn => 'Đã điểm danh hôm nay!';

  @override
  String get greetingMorning => 'Chào buổi sáng';

  @override
  String get greetingAfternoon => 'Chào buổi chiều';

  @override
  String get greetingEvening => 'Chào buổi tối';

  @override
  String get dailyMotivation1 => 'Chúc may mắn đồng hành cùng bạn hôm nay';

  @override
  String get dailyMotivation2 => 'Những khả năng mới đang chờ đón bạn';

  @override
  String get dailyMotivation3 => 'Hãy tin vào trực giác của bạn hôm nay';

  @override
  String get dailyMotivation4 => 'Thay đổi nhỏ mang lại may mắn lớn';

  @override
  String get dailyMotivation5 => 'Hôm nay có thể có duyên đặc biệt tìm đến bạn';

  @override
  String get dailyMotivation6 => 'Hãy lắng nghe tiếng nói bên trong';

  @override
  String get dailyMotivation7 =>
      'Hãy lấp đầy ngày của bạn bằng năng lượng tích cực';

  @override
  String get emptyStateFirstFortune => 'Xem vận mệnh đầu tiên';

  @override
  String get sharePromptTitle => 'Chia sẻ kết quả với bạn bè';

  @override
  String get shareAsImage => 'Chia sẻ hình ảnh';

  @override
  String get shareAsText => 'Chia sẻ văn bản';

  @override
  String get onboardingAhaTitle => 'Vận mệnh cung hoàng đạo';

  @override
  String get onboardingAhaDesc => 'Chọn ngày sinh để xem vận mệnh mini ngay';

  @override
  String get onboardingAhaMore =>
      'Hoàn thiện hồ sơ để nhận phân tích chi tiết hơn ✨';

  @override
  String get zodiacAries => 'Bạch Dương';

  @override
  String get zodiacTaurus => 'Kim Ngưu';

  @override
  String get zodiacGemini => 'Song Tử';

  @override
  String get zodiacCancer => 'Cự Giải';

  @override
  String get zodiacLeo => 'Sư Tử';

  @override
  String get zodiacVirgo => 'Xử Nữ';

  @override
  String get zodiacLibra => 'Thiên Bình';

  @override
  String get zodiacScorpio => 'Thiên Yết';

  @override
  String get zodiacSagittarius => 'Nhân Mã';

  @override
  String get zodiacCapricorn => 'Ma Kết';

  @override
  String get zodiacAquarius => 'Bảo Bình';

  @override
  String get zodiacPisces => 'Song Ngư';

  @override
  String get zodiacFortuneAries =>
      'Bạn tràn đầy đam mê và dũng cảm! Năng lượng mạnh mẽ cho những khởi đầu mới.';

  @override
  String get zodiacFortuneTaurus =>
      'Bạn theo đuổi sự ổn định và thịnh vượng! Nỗ lực bền bỉ sẽ mang lại quả ngọt.';

  @override
  String get zodiacFortuneGemini =>
      'Trí thông minh và khả năng giao tiếp tỏa sáng! Các mối quan hệ đa dạng mang đến may mắn.';

  @override
  String get zodiacFortuneCancer =>
      'Trái tim ấm áp và trực giác mạnh mẽ! Người thân là chìa khóa vận may của bạn.';

  @override
  String get zodiacFortuneLeo =>
      'Đầy sức hút và tự tin! Cơ hội thể hiện khả năng lãnh đạo đang chờ đợi.';

  @override
  String get zodiacFortuneVirgo =>
      'Tinh tế và giỏi phân tích! Sự cầu toàn dẫn đến những cơ hội đặc biệt.';

  @override
  String get zodiacFortuneLibra =>
      'Yêu sự hài hòa và cái đẹp! Những lựa chọn cân bằng mang lại may mắn.';

  @override
  String get zodiacFortuneScorpio =>
      'Sở hữu sự sâu sắc và tập trung! Tin vào trực giác để đón bước ngoặt lớn.';

  @override
  String get zodiacFortuneSagittarius =>
      'Yêu tự do và phiêu lưu! Trải nghiệm mới sẽ làm phong phú cuộc sống.';

  @override
  String get zodiacFortuneCapricorn =>
      'Biểu tượng của trách nhiệm và kiên nhẫn! Nỗ lực thầm lặng sắp được đền đáp xứng đáng.';

  @override
  String get zodiacFortuneAquarius =>
      'Sáng tạo và tiến bộ! Góc nhìn độc đáo tạo ra cơ hội đặc biệt.';

  @override
  String get zodiacFortunePisces =>
      'Giàu cảm xúc và trí tưởng tượng! Khiếu thẩm mỹ mở cánh cửa may mắn.';

  @override
  String get czRat => 'Tý (Chuột)';

  @override
  String get czOx => 'Sửu (Trâu)';

  @override
  String get czTiger => 'Dần (Hổ)';

  @override
  String get czRabbit => 'Mão (Mèo)';

  @override
  String get czDragon => 'Thìn (Rồng)';

  @override
  String get czSnake => 'Tỵ (Rắn)';

  @override
  String get czHorse => 'Ngọ (Ngựa)';

  @override
  String get czGoat => 'Mùi (Dê)';

  @override
  String get czMonkey => 'Thân (Khỉ)';

  @override
  String get czRooster => 'Dậu (Gà)';

  @override
  String get czDog => 'Tuất (Chó)';

  @override
  String get czPig => 'Hợi (Lợn)';

  @override
  String get diaryTitle => 'Nhật ký vận mệnh';

  @override
  String get diaryHint => 'Viết suy nghĩ của bạn về kết quả này...';

  @override
  String get diarySave => 'Lưu';

  @override
  String get diarySaved => 'Đã lưu nhật ký';

  @override
  String get diaryEmpty => 'Nhấn để ghi lại suy nghĩ của bạn';

  @override
  String get palmEduTitle => 'Hướng dẫn xem tay';

  @override
  String get palmEduBannerTitle => 'Tìm hiểu các đường chỉ tay';

  @override
  String get palmEduBannerDesc => 'Khám phá ý nghĩa của từng đường chỉ tay';

  @override
  String get palmEduIntroTitle => 'Cơ bản về xem tay';

  @override
  String get palmEduIntroDesc =>
      'Xem tay là công cụ tự khám phá với hàng nghìn năm lịch sử. Qua các đường nét và hình dáng lòng bàn tay, bạn có thể đọc được tính cách, tài năng và dòng chảy cuộc sống.';

  @override
  String get palmEduMajorLines => '4 ĐƯỜNG CHÍNH';

  @override
  String get palmEduLifeLine => 'Đường sinh mệnh';

  @override
  String get palmEduLifeLineDesc =>
      'Chạy từ giữa ngón cái và ngón trỏ xuống cổ tay. Đại diện cho sức sống, sức khỏe và năng lượng.';

  @override
  String get palmEduLifeLineTips =>
      'Độ dài đường sinh mệnh không liên quan trực tiếp đến tuổi thọ. Độ sâu và rõ ràng quan trọng hơn — đường sâu, rõ cho thấy sức sống mạnh mẽ.';

  @override
  String get palmEduHeadLine => 'Đường trí tuệ';

  @override
  String get palmEduHeadLineDesc =>
      'Bắt đầu giữa ngón cái và ngón trỏ, cắt ngang lòng bàn tay. Thể hiện phong cách tư duy, trí tuệ và cách học.';

  @override
  String get palmEduHeadLineTips =>
      'Đường thẳng cho thấy tư duy logic/phân tích, đường cong cho thấy tư duy sáng tạo/trực giác. Đường dài hơn nghĩa là thích suy ngẫm sâu.';

  @override
  String get palmEduHeartLine => 'Đường tình cảm';

  @override
  String get palmEduHeartLineDesc =>
      'Bắt đầu dưới ngón út và kéo dài về phía ngón trỏ. Đại diện cho cách thể hiện cảm xúc, tình yêu và phong cách quan hệ.';

  @override
  String get palmEduHeartLineTips =>
      'Đường dài đến ngón trỏ cho thấy theo đuổi tình yêu lý tưởng; kết thúc ở ngón giữa cho thấy cách tiếp cận thực tế. Đường cong sâu hơn nghĩa là cảm xúc phong phú hơn.';

  @override
  String get palmEduFateLine => 'Đường vận mệnh';

  @override
  String get palmEduFateLineDesc =>
      'Chạy thẳng đứng từ cổ tay lên ngón giữa. Thể hiện hướng nghề nghiệp, mục đích sống và thành tựu xã hội.';

  @override
  String get palmEduFateLineTips =>
      'Không có đường vận mệnh? Đừng lo — điều này phổ biến ở người sống tự do. Nhiều nhánh cho thấy sự đa tài.';

  @override
  String get palmEduMinorLines => 'ĐƯỜNG PHỤ';

  @override
  String get palmEduSunLine => 'Đường mặt trời (Đường thành công)';

  @override
  String get palmEduSunLineDesc =>
      'Đường thẳng đứng dưới ngón áp út, liên quan đến danh tiếng, thành công và tài năng nghệ thuật.';

  @override
  String get palmEduSunLineTips =>
      'Đường mặt trời rõ ràng cho thấy khả năng được công nhận. Nó có thể xuất hiện muộn nên nỗ lực liên tục rất quan trọng.';

  @override
  String get palmEduHealthLine => 'Đường sức khỏe';

  @override
  String get palmEduHealthLineDesc =>
      'Chạy từ dưới ngón út về phía cổ tay, cho biết tình trạng sức khỏe tổng thể.';

  @override
  String get palmEduHealthLineTips =>
      'Không có đường sức khỏe thực ra là dấu hiệu tốt. Đường rõ ràng có thể nghĩa là cần chú ý sức khỏe hơn.';

  @override
  String get palmEduMarriageLine => 'Đường hôn nhân';

  @override
  String get palmEduMarriageLineDesc =>
      'Các đường ngang ngắn dưới ngón út, phía trên đường tình cảm. Cho biết các mối quan hệ quan trọng và thời điểm kết hôn.';

  @override
  String get palmEduMarriageLineTips =>
      'Số đường không phải số lần kết hôn — mà là số mối duyên sâu đậm. Đường dài và rõ nhất là mối duyên quan trọng nhất.';

  @override
  String get palmEduHandShape => 'PHÂN TÍCH HÌNH DÁNG TAY';

  @override
  String get palmEduHandShapeTitle => 'Hình dáng lòng bàn tay và ngón tay';

  @override
  String get palmEduHandShapeDesc =>
      'Kích thước lòng bàn tay, tỷ lệ độ dài ngón tay và hình dáng đốt ngón cũng là yếu tố quan trọng để hiểu tính cách và tài năng.';

  @override
  String get palmEduHandShapeTips =>
      'Lòng bàn tay rộng với ngón ngắn cho thấy tính thực tế; lòng bàn tay hẹp với ngón dài cho thấy xu hướng phân tích/học thuật. Đốt ngón nổi bật thích tư duy hệ thống.';

  @override
  String get palmEduTipTitle => 'Để đọc chính xác hơn';

  @override
  String get palmEduTipDesc =>
      'Phân tích cả hai tay cùng lúc cho kết quả tốt hơn. Tay trái thể hiện bản chất bẩm sinh, tay phải thể hiện nỗ lực hiện tại. Chụp ảnh trong ánh sáng tốt với lòng bàn tay mở nhẹ.';

  @override
  String get seasonNewYear => 'Vận mệnh năm mới';

  @override
  String get seasonNewYearDesc =>
      'Bắt đầu năm mới bằng cách xem vận mệnh của bạn';

  @override
  String get seasonSpring => 'Khởi đầu mùa xuân';

  @override
  String get seasonSpringDesc =>
      'Xem vận mệnh hôm nay cho khởi đầu mới mùa xuân';

  @override
  String get seasonSummer => 'Phân tích tay mùa hè';

  @override
  String get seasonSummerDesc =>
      'Đọc năng lượng của bạn qua chỉ tay mùa hè sôi động';

  @override
  String get seasonAutumn => 'Nhân tướng mùa thu';

  @override
  String get seasonAutumnDesc =>
      'Mùa thu hoạch, khám phá câu chuyện trên gương mặt bạn';

  @override
  String get seasonYearEnd => 'Xem trước năm tới';

  @override
  String get seasonYearEndDesc => 'Kết thúc năm, xem trước vận mệnh năm tới';

  @override
  String get seasonTagSpring => 'Xuân gợi ý';

  @override
  String get seasonTagSummer => 'Hạ gợi ý';

  @override
  String get seasonTagAutumn => 'Thu gợi ý';

  @override
  String get seasonTagWinter => 'Đông gợi ý';

  @override
  String get seasonTagEvent => 'Sự kiện mùa';

  @override
  String get referralTitle => 'Mời bạn bè';

  @override
  String get referralDesc =>
      'Mời bạn bè và cả hai đều nhận 2 tín dụng miễn phí!';

  @override
  String get referralMyCode => 'Mã của tôi';

  @override
  String get referralEnterCode => 'Bạn có mã giới thiệu từ bạn bè?';

  @override
  String get referralApply => 'Áp dụng';

  @override
  String referralShareText(String code) {
    return 'Xem bói AI miễn phí trên Fortella! Mã giới thiệu: $code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count bạn bè đã chấp nhận lời mời';
  }

  @override
  String referralSuccess(int credits) {
    return 'Đã áp dụng mã giới thiệu! Bạn nhận được $credits tín dụng';
  }

  @override
  String get referralInvalidCode => 'Mã giới thiệu không hợp lệ';

  @override
  String get referralOwnCode =>
      'Không thể sử dụng mã giới thiệu của chính mình';

  @override
  String get referralAlreadyUsed => 'Bạn đã sử dụng mã giới thiệu rồi';

  @override
  String get referralAlreadyApplied => 'Đã áp dụng mã giới thiệu';

  @override
  String get referralError => 'Lỗi khi xử lý mã giới thiệu';
}
