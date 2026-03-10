enum HandSide {
  left,
  right,
}

enum HandLineType {
  life,
  head,
  heart,
  fate,
  sun,
  health,
  marriage,
  travel,
  intuition,
}

class HandSummaryCard {
  final String title;
  final String body;

  const HandSummaryCard({
    required this.title,
    required this.body,
  });
}

class HandLineCard {
  final String title;
  final String body;

  const HandLineCard({
    required this.title,
    required this.body,
  });
}

class HandLineContent {
  final HandLineType type;
  final String title;
  final String summary;
  final List<HandLineCard> cards;

  const HandLineContent({
    required this.type,
    required this.title,
    required this.summary,
    required this.cards,
  });
}
