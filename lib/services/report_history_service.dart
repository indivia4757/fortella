import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';

class ReportHistoryService extends ChangeNotifier {
  static const String _storageKey = 'report_history';
  static const int _maxReports = 100;

  List<ReportHistory> _reports = [];
  bool _isLoaded = false;

  List<ReportHistory> get reports => List.unmodifiable(_reports);
  bool get isLoaded => _isLoaded;

  List<ReportHistory> getByType(ReportType type, {bool newestFirst = true}) {
    final filtered = _reports.where((r) => r.type == type).toList();
    if (!newestFirst) {
      filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    }
    return filtered;
  }

  ReportHistory? get latest => _reports.isNotEmpty ? _reports.first : null;

  List<ReportHistory> getRecent([int count = 5]) =>
      _reports.take(count).toList();

  Future<void> load() async {
    if (_isLoaded) return;
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_storageKey) ?? [];
    _reports = jsonList
        .map((s) => ReportHistory.fromJsonString(s))
        .whereType<ReportHistory>()
        .toList();
    _reports.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    _isLoaded = true;
    notifyListeners();
  }

  Future<ReportHistory> save({
    required ReportType type,
    required FortuneResult result,
    String? subtitle,
  }) async {
    final report = ReportHistory(
      id: const Uuid().v4(),
      type: type,
      result: result,
      createdAt: DateTime.now(),
      subtitle: subtitle,
    );

    _reports.insert(0, report);

    if (_reports.length > _maxReports) {
      _reports.removeRange(_maxReports, _reports.length);
    }

    await _persist();
    notifyListeners();
    return report;
  }

  Future<void> delete(String id) async {
    _reports.removeWhere((r) => r.id == id);
    await _persist();
    notifyListeners();
  }

  Future<void> deleteAllByType(ReportType type) async {
    _reports.removeWhere((r) => r.type == type);
    await _persist();
    notifyListeners();
  }

  Future<void> clearAll() async {
    _reports.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
    notifyListeners();
  }

  /// 일기 메모/감정 태그 업데이트
  Future<void> updateDiary(String id, {String? diaryNote, String? mood}) async {
    final index = _reports.indexWhere((r) => r.id == id);
    if (index == -1) return;
    _reports[index] = _reports[index].copyWith(
      diaryNote: diaryNote,
      mood: mood,
    );
    await _persist();
    notifyListeners();
  }

  /// 일기가 있는 리포트만 반환
  List<ReportHistory> get diaryReports =>
      _reports.where((r) => r.hasDiary).toList();

  int countByType(ReportType type) =>
      _reports.where((r) => r.type == type).length;

  int get totalCount => _reports.length;

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _reports.map((r) => r.toJsonString()).toList();
    await prefs.setStringList(_storageKey, jsonList);
  }
}
