import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';
import '../widgets/share_card.dart';

/// 운세 결과를 비주얼 카드로 변환하여 공유하는 서비스
class ShareService {
  /// 결과를 이미지 카드로 만들어 share_plus로 공유
  static Future<void> shareResultCard(
    BuildContext context,
    FortuneResult result,
    ReportType reportType,
  ) async {
    final repaintKey = GlobalKey();

    // OverlayEntry로 오프스크린 렌더링
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: -1000, // 화면 밖
        top: -1000,
        child: Material(
          color: Colors.transparent,
          child: ShareCard(
            result: result,
            reportType: reportType,
            repaintKey: repaintKey,
          ),
        ),
      ),
    );

    Overlay.of(context).insert(overlayEntry);

    // 렌더링 대기
    await Future.delayed(const Duration(milliseconds: 200));

    try {
      final boundary = repaintKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        overlayEntry.remove();
        return;
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        overlayEntry.remove();
        return;
      }

      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/fortella_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      overlayEntry.remove();

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Fortella - ${result.title}',
      );
    } catch (e) {
      overlayEntry.remove();
      // 이미지 공유 실패 시 텍스트 공유 폴백
      await Share.share(
        '${result.title}\n${result.overallSummary}\n\n- Fortella',
      );
    }
  }

  /// 텍스트 기반 공유 (폴백)
  static Future<void> shareText(FortuneResult result) async {
    await Share.share(result.toShareText());
  }
}
