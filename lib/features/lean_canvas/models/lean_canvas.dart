enum LeanCanvasSection {
  problem,
  solution,
  uniqueValueProposition,
  unfairAdvantage,
  customerSegments,
  channels,
  keyMetrics,
  costStructure,
  revenueStreams;

  String get title => switch (this) {
        LeanCanvasSection.problem => 'Problem',
        LeanCanvasSection.solution => 'Solution',
        LeanCanvasSection.uniqueValueProposition => 'Unique Value Proposition',
        LeanCanvasSection.unfairAdvantage => 'Unfair Advantage',
        LeanCanvasSection.customerSegments => 'Customer Segments',
        LeanCanvasSection.channels => 'Channels',
        LeanCanvasSection.keyMetrics => 'Key Metrics',
        LeanCanvasSection.costStructure => 'Cost Structure',
        LeanCanvasSection.revenueStreams => 'Revenue Streams',
      };

  String get placeholder => switch (this) {
        LeanCanvasSection.problem =>
          'Describe the customer problems or unmet needs.',
        LeanCanvasSection.solution =>
          'Describe the solution or product approach.',
        LeanCanvasSection.uniqueValueProposition =>
          'Define the core value your business delivers.',
        LeanCanvasSection.unfairAdvantage =>
          'Describe advantages that are difficult to replicate.',
        LeanCanvasSection.customerSegments =>
          'Define the customers or users you are targeting.',
        LeanCanvasSection.channels =>
          'Describe how customers will discover, access, or buy the solution.',
        LeanCanvasSection.keyMetrics =>
          'Define the metrics that matter to the business.',
        LeanCanvasSection.costStructure =>
          'Capture the major costs associated with the business.',
        LeanCanvasSection.revenueStreams =>
          'Describe how the business generates revenue.',
      };
}

class LeanCanvas {
  const LeanCanvas({
    required this.id,
    required this.updatedAt,
    required this.entries,
  });

  factory LeanCanvas.empty() => LeanCanvas(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        updatedAt: DateTime.now(),
        entries: {
          for (final section in LeanCanvasSection.values) section: '',
        },
      );

  factory LeanCanvas.fromJson(Map<String, dynamic> json) {
    final rawEntries = Map<String, dynamic>.from(json['entries'] as Map);

    return LeanCanvas(
      id: json['id'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      entries: {
        for (final section in LeanCanvasSection.values)
          section: _readEntry(rawEntries, section),
      },
    );
  }

  static String _readEntry(
    Map<String, dynamic> entries,
    LeanCanvasSection section,
  ) {
    // Current names
    final current = entries[section.name];

    if (current is String) {
      return current;
    }

    // Compatibility with the previous model's names.
    if (section == LeanCanvasSection.revenueStreams) {
      return entries['revenueStreams'] as String? ??
          entries['revenueStructure'] as String? ??
          '';
    }

    return '';
  }

  final String id;
  final DateTime updatedAt;
  final Map<LeanCanvasSection, String> entries;

  LeanCanvas update(
    LeanCanvasSection section,
    String value,
  ) =>
      LeanCanvas(
        id: id,
        updatedAt: DateTime.now(),
        entries: {
          ...entries,
          section: value,
        },
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'updatedAt': updatedAt.toIso8601String(),
        'entries': {
          for (final entry in entries.entries) entry.key.name: entry.value,
        },
      };
}
