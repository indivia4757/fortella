import 'dart:convert';
import 'fortune_result.dart';

enum ReportType {
  palm,
  coupleCompatibility,
  saju,
  todayFortune,
  monthlyFortune,
  biorhythm,
  tarot,
  faceReading;

  String get key => name;

  String get displayIcon {
    switch (this) {
      case ReportType.palm:
        return '🤚';
      case ReportType.coupleCompatibility:
        return '💕';
      case ReportType.saju:
        return '🔮';
      case ReportType.todayFortune:
        return '☀️';
      case ReportType.monthlyFortune:
        return '📅';
      case ReportType.biorhythm:
        return '📊';
      case ReportType.tarot:
        return '🃏';
      case ReportType.faceReading:
        return '👤';
    }
  }

  static ReportType? fromKey(String key) {
    for (final type in ReportType.values) {
      if (type.key == key) return type;
    }
    return null;
  }
}

class ReportHistory {
  final String id;
  final ReportType type;
  final FortuneResult result;
  final DateTime createdAt;
  final String? subtitle;

  const ReportHistory({
    required this.id,
    required this.type,
    required this.result,
    required this.createdAt,
    this.subtitle,
  });

  factory ReportHistory.fromJson(Map<String, dynamic> json) {
    return ReportHistory(
      id: json['id'] as String,
      type: ReportType.fromKey(json['type'] as String) ?? ReportType.todayFortune,
      result: FortuneResult.fromJson(json['result'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      subtitle: json['subtitle'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.key,
        'result': result.toJson(),
        'created_at': createdAt.toIso8601String(),
        if (subtitle != null) 'subtitle': subtitle,
      };

  String toJsonString() => jsonEncode(toJson());

  static ReportHistory? fromJsonString(String jsonString) {
    try {
      return ReportHistory.fromJson(
        jsonDecode(jsonString) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }
}
