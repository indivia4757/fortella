import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/report_history.dart';

class FeatureUsageService extends ChangeNotifier {
  static const String _usageCountPrefix = 'feature_usage_count_';
  static const String _lastUsedPrefix = 'feature_last_used_';
  static const String _firstUsedPrefix = 'feature_first_used_';

  final Map<ReportType, int> _usageCounts = {};
  final Map<ReportType, DateTime?> _lastUsed = {};
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  int getUsageCount(ReportType type) => _usageCounts[type] ?? 0;

  DateTime? getLastUsed(ReportType type) => _lastUsed[type];

  bool hasUsed(ReportType type) => (_usageCounts[type] ?? 0) > 0;

  List<ReportType> get unusedFeatures =>
      ReportType.values.where((t) => !hasUsed(t)).toList();

  List<ReportType> get usedFeatures =>
      ReportType.values.where((t) => hasUsed(t)).toList();

  ReportType? get mostUsedFeature {
    ReportType? best;
    int bestCount = 0;
    for (final entry in _usageCounts.entries) {
      if (entry.value > bestCount) {
        bestCount = entry.value;
        best = entry.key;
      }
    }
    return best;
  }

  Future<void> load() async {
    if (_isLoaded) return;
    final prefs = await SharedPreferences.getInstance();
    for (final type in ReportType.values) {
      _usageCounts[type] =
          prefs.getInt('$_usageCountPrefix${type.key}') ?? 0;
      final lastUsedStr =
          prefs.getString('$_lastUsedPrefix${type.key}');
      _lastUsed[type] =
          lastUsedStr != null ? DateTime.tryParse(lastUsedStr) : null;
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> recordUsage(ReportType type) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();

    _usageCounts[type] = (_usageCounts[type] ?? 0) + 1;
    _lastUsed[type] = now;

    await prefs.setInt(
        '$_usageCountPrefix${type.key}', _usageCounts[type]!);
    await prefs.setString(
        '$_lastUsedPrefix${type.key}', now.toIso8601String());

    final firstUsedKey = '$_firstUsedPrefix${type.key}';
    if (!prefs.containsKey(firstUsedKey)) {
      await prefs.setString(firstUsedKey, now.toIso8601String());
    }

    notifyListeners();
  }

  int get totalUsageCount =>
      _usageCounts.values.fold(0, (sum, count) => sum + count);
}
