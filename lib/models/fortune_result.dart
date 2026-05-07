import 'dart:convert';

class SubDetail {
  final String label;
  final String value;

  const SubDetail({required this.label, required this.value});

  factory SubDetail.fromJson(Map<String, dynamic> json) {
    return SubDetail(
      label: json['label'] as String? ?? '',
      value: json['value'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
      };
}

class FortuneSection {
  final String icon;
  final String title;
  final String summary;
  final String detail;
  final int? score;
  final List<String> tags;
  final List<SubDetail> subDetails;
  final String? advice;

  const FortuneSection({
    required this.icon,
    required this.title,
    required this.summary,
    required this.detail,
    this.score,
    this.tags = const [],
    this.subDetails = const [],
    this.advice,
  });

  factory FortuneSection.fromJson(Map<String, dynamic> json) {
    return FortuneSection(
      icon: json['icon'] as String? ?? 'auto_awesome',
      title: json['title'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      detail: json['detail'] as String? ?? '',
      score: json['score'] as int?,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      subDetails: (json['sub_details'] as List<dynamic>?)
              ?.map((e) => SubDetail.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      advice: json['advice'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'icon': icon,
        'title': title,
        'summary': summary,
        'detail': detail,
        if (score != null) 'score': score,
        'tags': tags,
        'sub_details': subDetails.map((e) => e.toJson()).toList(),
        if (advice != null) 'advice': advice,
      };
}

class FortuneActionItem {
  final String title;
  final String description;

  const FortuneActionItem({
    required this.title,
    required this.description,
  });

  factory FortuneActionItem.fromJson(Map<String, dynamic> json) {
    return FortuneActionItem(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
      };
}

class FortuneResult {
  final String title;
  final String overallSummary;
  final int overallScore;
  final List<FortuneSection> sections;
  final FortuneActionItem? actionItem;
  final List<String> keywords;

  const FortuneResult({
    required this.title,
    required this.overallSummary,
    required this.overallScore,
    required this.sections,
    this.actionItem,
    this.keywords = const [],
  });

  factory FortuneResult.fromJson(Map<String, dynamic> json) {
    return FortuneResult(
      title: json['title'] as String? ?? '',
      overallSummary: json['overall_summary'] as String? ?? '',
      overallScore: json['overall_score'] as int? ?? 50,
      sections: (json['sections'] as List<dynamic>?)
              ?.map((e) => FortuneSection.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      actionItem: json['action_item'] != null
          ? FortuneActionItem.fromJson(
              json['action_item'] as Map<String, dynamic>)
          : null,
      keywords: (json['keywords'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  factory FortuneResult.fromRawText(String text) {
    return FortuneResult(
      title: '',
      overallSummary: text,
      overallScore: 0,
      sections: [],
    );
  }

  static FortuneResult parse(String responseBody) {
    try {
      final json = jsonDecode(responseBody) as Map<String, dynamic>;
      return FortuneResult.fromJson(json);
    } catch (_) {
      return FortuneResult.fromRawText(responseBody);
    }
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'overall_summary': overallSummary,
        'overall_score': overallScore,
        'sections': sections.map((e) => e.toJson()).toList(),
        if (actionItem != null) 'action_item': actionItem!.toJson(),
        'keywords': keywords,
      };

  String toShareText() {
    final buffer = StringBuffer();
    buffer.writeln(title);
    buffer.writeln();
    buffer.writeln(overallSummary);
    for (final section in sections) {
      buffer.writeln();
      buffer.writeln('[${ section.title }]');
      buffer.writeln(section.summary);
      buffer.writeln(section.detail);
      for (final sub in section.subDetails) {
        buffer.writeln('  • ${sub.label}: ${sub.value}');
      }
      if (section.advice != null && section.advice!.isNotEmpty) {
        buffer.writeln('  💡 ${section.advice}');
      }
    }
    if (actionItem != null) {
      buffer.writeln();
      buffer.writeln('[${actionItem!.title}]');
      buffer.writeln(actionItem!.description);
    }
    return buffer.toString();
  }
}
