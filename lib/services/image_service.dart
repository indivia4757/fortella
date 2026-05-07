import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ImageService {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickImageFromCamera({String prefix = 'img'}) =>
      _pickAndCopyUniquely(ImageSource.camera, prefix: prefix);

  static Future<File?> pickImageFromGallery({String prefix = 'img'}) =>
      _pickAndCopyUniquely(ImageSource.gallery, prefix: prefix);

  static Future<File?> _pickAndCopyUniquely(
    ImageSource source, {
    required String prefix,
  }) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (picked == null) return null;

      // image_picker가 imageQuality 적용 시 고정 경로(scaled_*.jpg)에 저장하여
      // 같은 화면에서 연속 촬영 시 이전 파일이 덮어써지는 문제 회피
      final tempDir = await getTemporaryDirectory();
      final unique =
          '${prefix}_${DateTime.now().microsecondsSinceEpoch}.jpg';
      return await File(picked.path).copy('${tempDir.path}/$unique');
    } catch (e) {
      throw Exception(
          '${source == ImageSource.camera ? "카메라" : "갤러리"}에서 이미지를 가져오는 중 오류 발생: $e');
    }
  }

  static Future<String> convertToBase64(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      return base64Encode(bytes);
    } catch (e) {
      throw Exception('이미지를 Base64로 변환하는 중 오류 발생: $e');
    }
  }
}
