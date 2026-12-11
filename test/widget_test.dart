import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibecheck/core/app.dart';
import 'package:vibecheck/features/lean_canvas/models/lean_canvas.dart';
import 'package:vibecheck/features/swot/models/swot_analysis.dart';
import 'package:vibecheck/features/swot/presentation/swot_analysis_screen.dart';
import 'package:vibecheck/features/swot/services/swot_local_storage.dart';
import 'package:vibecheck/theme/app_theme.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('SWOT persistence keeps each quadrant independent', () async {
    final storage = SwotLocalStorage();
    final analysis = SwotAnalysis.empty()
        .update(SwotQuadrant.strengths, 'Strong customer retention')
        .update(SwotQuadrant.threats, 'New market entrants');

    await storage.save(analysis);
    final restored = await storage.load();

    expect(
        restored?.entries[SwotQuadrant.strengths], 'Strong customer retention');
    expect(restored?.entries[SwotQuadrant.threats], 'New market entrants');
    expect(restored?.entries[SwotQuadrant.weaknesses], isEmpty);
  });

  test('Lean Canvas exposes only the nine required strategic sections', () {
    expect(
      LeanCanvasSection.values.map((section) => section.title),
      equals([
        'Problem',
        'Solution',
        'Unique Value Proposition',
        'Unfair Advantage',
        'Customer Segments',
        'Channels',
        'Key Metrics',
        'Cost Structure',
        'Revenue Streams',
      ]),
    );
  });

  testWidgets('SWOT workspace renders all four editable quadrants',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: AppTheme.dark, home: const SwotAnalysisScreen()));
    await tester.pumpAndSettle();

    for (final title in [
      'Strengths',
      'Weaknesses',
      'Opportunities',
      'Threats'
    ]) {
      expect(find.text(title), findsOneWidget);
    }

    await tester.tap(find.byIcon(Icons.edit_outlined).first);
    await tester.pumpAndSettle();
    await tester.enterText(
        find.byType(TextField).first, 'Durable customer trust');
    await tester.tap(find.text('Save').last);
    await tester.pumpAndSettle();

    expect(find.text('Durable customer trust'), findsAtLeastNWidgets(1));
  });

  testWidgets('Toolkit opens SWOT Analysis through the app router',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VibeCheckApp()));
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Toolkit'));
    await tester.pumpAndSettle();
    expect(find.text('Lean Canvas'), findsOneWidget);
    expect(find.text('SWOT Analysis'), findsOneWidget);

    await tester.tap(find.text('SWOT Analysis'));
    await tester.pumpAndSettle();
    expect(find.text('Strengths'), findsOneWidget);
    expect(find.text('Threats'), findsOneWidget);
  });
}
