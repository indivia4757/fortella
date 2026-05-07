import 'dart:convert';
import 'package:flutter/foundation.dart';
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
  final String? diaryNote;
  final String? mood;

  const ReportHistory({
    required this.id,
    required this.type,
    required this.result,
    required this.createdAt,
    this.subtitle,
    this.diaryNote,
    this.mood,
  });

  ReportHistory copyWith({
    String? diaryNote,
    String? mood,
  }) {
    return ReportHistory(
      id: id,
      type: type,
      result: result,
      createdAt: createdAt,
      subtitle: subtitle,
      diaryNote: diaryNote ?? this.diaryNote,
      mood: mood ?? this.mood,
    );
  }

  bool get hasDiary => (diaryNote != null && diaryNote!.isNotEmpty) || mood != null;

  factory ReportHistory.fromJson(Map<String, dynamic> json) {
    return ReportHistory(
      id: json['id'] as String,
      type: ReportType.fromKey(json['type'] as String) ?? ReportType.todayFortune,
      result: FortuneResult.fromJson(json['result'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
      subtitle: json['subtitle'] as String?,
      diaryNote: json['diary_note'] as String?,
      mood: json['mood'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.key,
        'result': result.toJson(),
        'created_at': createdAt.toIso8601String(),
        if (subtitle != null) 'subtitle': subtitle,
        if (diaryNote != null) 'diary_note': diaryNote,
        if (mood != null) 'mood': mood,
      };

  String toJsonString() => jsonEncode(toJson());

  static ReportHistory? fromJsonString(String jsonString) {
    try {
      return ReportHistory.fromJson(
        jsonDecode(jsonString) as Map<String, dynamic>,
      );
    } catch (e) {
      debugPrint('ReportHistory: JSON 파싱 실패 (손상된 데이터 무시됨): $e');
      return null;
    }
  }
}
