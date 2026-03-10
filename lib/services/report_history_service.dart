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

  List<ReportHistory> getByType(ReportType type) =>
      _reports.where((r) => r.type == type).toList();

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
      _reports = _reports.sublist(0, _maxReports);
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

  int countByType(ReportType type) =>
      _reports.where((r) => r.type == type).length;

  int get totalCount => _reports.length;

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _reports.map((r) => r.toJsonString()).toList();
    await prefs.setStringList(_storageKey, jsonList);
  }
}
