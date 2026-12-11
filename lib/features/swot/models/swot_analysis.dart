enum SwotQuadrant {
  strengths,
  weaknesses,
  opportunities,
  threats;

  String get title => switch (this) {
        SwotQuadrant.strengths => 'Strengths',
        SwotQuadrant.weaknesses => 'Weaknesses',
        SwotQuadrant.opportunities => 'Opportunities',
        SwotQuadrant.threats => 'Threats',
      };

  String get indicator => switch (this) {
        SwotQuadrant.strengths => 'S',
        SwotQuadrant.weaknesses => 'W',
        SwotQuadrant.opportunities => 'O',
        SwotQuadrant.threats => 'T',
      };

  String get description => switch (this) {
        SwotQuadrant.strengths => 'Internal positive factors.',
        SwotQuadrant.weaknesses => 'Internal negative factors.',
        SwotQuadrant.opportunities => 'External positive factors.',
        SwotQuadrant.threats => 'External risks or challenges.',
      };

  String get placeholder => switch (this) {
        SwotQuadrant.strengths =>
          'List the internal strengths that give your business an advantage...',
        SwotQuadrant.weaknesses =>
          'Identify internal weaknesses or limitations...',
        SwotQuadrant.opportunities =>
          'Describe external opportunities the business could take advantage of...',
        SwotQuadrant.threats =>
          'Identify external threats, risks, or market challenges...',
      };
}

class SwotAnalysis {
  const SwotAnalysis({required this.updatedAt, required this.entries});

  factory SwotAnalysis.empty() => SwotAnalysis(
      updatedAt: DateTime.now(),
      entries: {for (final quadrant in SwotQuadrant.values) quadrant: ''});

  factory SwotAnalysis.fromJson(Map<String, dynamic> json) {
    final rawEntries = Map<String, dynamic>.from(json['entries'] as Map);
    return SwotAnalysis(
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        entries: {
          for (final quadrant in SwotQuadrant.values)
            quadrant: rawEntries[quadrant.name] as String? ?? ''
        });
  }

  final DateTime updatedAt;
  final Map<SwotQuadrant, String> entries;

  SwotAnalysis update(SwotQuadrant quadrant, String value) => SwotAnalysis(
      updatedAt: DateTime.now(), entries: {...entries, quadrant: value});
  Map<String, dynamic> toJson() => {
        'updatedAt': updatedAt.toIso8601String(),
        'entries': {
          for (final entry in entries.entries) entry.key.name: entry.value
        }
      };
}
