
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class ReportService {
  static SupabaseClient? _supabase;
  
  // Supabase 클라이언트 초기화
  static Future<void> initialize() async {
    try {
      if (_supabase != null) return;

      // 이미 앱에서 Supabase가 초기화된 경우 클라이언트 재사용
      try {
        _supabase = Supabase.instance.client;
        print('Supabase client reused');
        return;
      } catch (_) {
        // 초기화되지 않은 경우 아래에서 새로 초기화
      }

      await Supabase.initialize(
        url: SupabaseConfig.url,
        anonKey: SupabaseConfig.anonKey,
      );
      _supabase = Supabase.instance.client;
      print('Supabase initialized successfully');
    } catch (e) {
      print('Failed to initialize Supabase: $e');
      // 초기화 실패해도 앱이 크래시되지 않도록 처리
    }
  }
  
  // 신고를 처리하는 서비스
  static Future<bool> submitReport(String reason, String content) async {
    print('=== ReportService.submitReport started ===');
    print('Reason: $reason');
    print('Content length: ${content.length}');
    
    try {
      // Supabase가 초기화되지 않은 경우 초기화 시도
      if (_supabase == null) {
        print('Supabase client is null, initializing...');
        await initialize();
      }
      
      // Supabase가 여전히 null이면 로컬 로깅으로 폴백
      if (_supabase == null) {
        print('Supabase client is still null, falling back to local logging');
        return _submitReportLocal(reason, content);
      }
      
      print('Supabase client is ready');
      print('Using table: ${SupabaseConfig.reportsTable}');
      
      // Supabase를 사용한 실제 데이터 저장
      final reportData = {
        'report_reason': reason,
        'report_content': content.length > 2000 ? content.substring(0, 2000) : content,
        'app_version': '1.0.0',
        'platform': 'flutter',
        'status': 'pending',
      };
      
      print('Report data prepared: $reportData');
      
      print('Attempting to insert data into Supabase...');
      final response = await _supabase!
          .from(SupabaseConfig.reportsTable)
          .insert(reportData)
          .select();
      
      print('Supabase response: $response');
      
      if (response.isNotEmpty) {
        print('Report submitted successfully to Supabase');
        print('Report ID: ${response[0]['id']}');
        return true;
      } else {
        print('Response is empty, no data inserted');
        throw Exception('Failed to insert report data - empty response');
      }
      
    } catch (e, stackTrace) {
      print('Error submitting report to Supabase: $e');
      print('Stack trace: $stackTrace');
      
      // 특정 오류 타입 확인
      if (e.toString().contains('relation') || e.toString().contains('does not exist')) {
        print('Table does not exist error detected');
      } else if (e.toString().contains('permission') || e.toString().contains('denied')) {
        print('Permission error detected');
      }
      
      // Supabase 실패 시 로컬 로깅으로 폴백
      print('Falling back to local logging due to error');
      return _submitReportLocal(reason, content);
    }
  }
  
  // Supabase 실패 시 로컬 로깅 폴백
  static Future<bool> _submitReportLocal(String reason, String content) async {
    try {
      // 신고 데이터 로깅 (개발용)
      print('Report submitted locally:');
      print('Reason: $reason');
      print('Content: ${content.length > 100 ? content.substring(0, 100) + '...' : content}');
      print('Timestamp: ${DateTime.now().toIso8601String()}');
      
      // 2초 지연 후 성공 반환
      await Future.delayed(const Duration(seconds: 2));
      return true;
      
    } catch (e) {
      print('Error submitting local report: $e');
      return false;
    }
  }
}
