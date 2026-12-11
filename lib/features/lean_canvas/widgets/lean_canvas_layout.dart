import 'package:flutter/material.dart';

import '../models/lean_canvas.dart';
import 'lean_canvas_section_card.dart';

class LeanCanvasLayout extends StatelessWidget {
  const LeanCanvasLayout({
    required this.canvas,
    required this.onSectionChanged,
    super.key,
  });

  final LeanCanvas canvas;
  final void Function(LeanCanvasSection section, String value) onSectionChanged;

  Widget _card(LeanCanvasSection section) {
    return LeanCanvasSectionCard(
      key: ValueKey(section),
      section: section,
      value: canvas.entries[section] ?? '',
      onValueChanged: (value) => onSectionChanged(section, value),
    );
  }

  Widget _gap() => const SizedBox(width: 12);

  Widget _rowGap() => const SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // ------------------------------------------------------------
        // DESKTOP
        // ------------------------------------------------------------
        if (constraints.maxWidth >= 1100) {
          return Column(
            children: [
              // Main canvas
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _card(LeanCanvasSection.problem),
                  ),
                  _gap(),
                  Expanded(
                    flex: 2,
                    child: Column(children: [
                      _card(LeanCanvasSection.solution),
                      _rowGap(),
                      _card(LeanCanvasSection.keyMetrics),
                    ]),
                  ),
                  _gap(),
                  Expanded(
                    flex: 3,
                    child: _card(LeanCanvasSection.uniqueValueProposition),
                  ),
                  _gap(),
                  Expanded(
                    flex: 2,
                    child: Column(children: [
                      _card(LeanCanvasSection.unfairAdvantage),
                      _rowGap(),
                      _card(LeanCanvasSection.channels),
                    ]),
                  ),
                  _gap(),
                  Expanded(
                    flex: 2,
                    child: _card(LeanCanvasSection.customerSegments),
                  ),
                ],
              ),

              _rowGap(),

              // Business model section
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 1,
                    child: _card(LeanCanvasSection.costStructure),
                  ),
                  _gap(),
                  Expanded(
                    flex: 2,
                    child: _card(LeanCanvasSection.revenueStreams),
                  ),
                ],
              ),
            ],
          );
        }

        // ------------------------------------------------------------
        // TABLET
        // ------------------------------------------------------------
        if (constraints.maxWidth >= 650) {
          const spacing = 12.0;
          final width = (constraints.maxWidth - spacing) / 2;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (final section in LeanCanvasSection.values)
                SizedBox(
                  width: width,
                  child: _card(section),
                ),
            ],
          );
        }

        // ------------------------------------------------------------
        // MOBILE
        // ------------------------------------------------------------
        return Column(
          children: [
            for (final section in LeanCanvasSection.values) ...[
              _card(section),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}
