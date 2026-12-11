import 'package:flutter/material.dart';

import '../models/swot_analysis.dart';
import 'swot_quadrant_card.dart';

class SwotCanvasLayout extends StatelessWidget {
  const SwotCanvasLayout(
      {required this.analysis, required this.onValueChanged, super.key});
  final SwotAnalysis analysis;
  final void Function(SwotQuadrant quadrant, String value) onValueChanged;

  Widget _quadrant(SwotQuadrant quadrant) => SwotQuadrantCard(
      key: ValueKey(quadrant),
      quadrant: quadrant,
      value: analysis.entries[quadrant] ?? '',
      onValueChanged: (value) => onValueChanged(quadrant, value));

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            final width = (constraints.maxWidth - 14) / 2;
            return Column(children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                    width: width, child: _quadrant(SwotQuadrant.strengths)),
                const SizedBox(width: 14),
                SizedBox(
                    width: width, child: _quadrant(SwotQuadrant.weaknesses))
              ]),
              const SizedBox(height: 14),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                    width: width, child: _quadrant(SwotQuadrant.opportunities)),
                const SizedBox(width: 14),
                SizedBox(width: width, child: _quadrant(SwotQuadrant.threats))
              ]),
            ]);
          }
          return Column(children: [
            for (final quadrant in SwotQuadrant.values)
              Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _quadrant(quadrant))
          ]);
        },
      );
}
