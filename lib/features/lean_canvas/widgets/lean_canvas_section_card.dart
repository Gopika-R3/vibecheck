import 'package:flutter/material.dart';

import '../models/lean_canvas.dart';
import '../../../widgets/surface_card.dart';

class LeanCanvasSectionCard extends StatefulWidget {
  const LeanCanvasSectionCard({
    required this.section,
    required this.value,
    required this.onValueChanged,
    super.key,
  });

  final LeanCanvasSection section;
  final String value;
  final ValueChanged<String> onValueChanged;

  @override
  State<LeanCanvasSectionCard> createState() => _LeanCanvasSectionCardState();
}

class _LeanCanvasSectionCardState extends State<LeanCanvasSectionCard> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant LeanCanvasSectionCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Sync external changes without disturbing the user's cursor while typing.
    if (widget.value != _controller.text) {
      final selection = _controller.selection;
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: selection.isValid && selection.end <= widget.value.length
            ? selection
            : TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  void _onChanged(String value) {
    widget.onValueChanged(value);
  }

  void _showAiPlaceholder() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.auto_awesome_outlined),
            SizedBox(width: 10),
            Text('Improve with AI'),
          ],
        ),
        content: const Text(
          'AI assistance will be available in a future update.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.section.title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),

          // Always editable. Click/touch anywhere and start typing.
          TextField(
            controller: _controller,
            onChanged: _onChanged,
            maxLines: null,
            minLines: 5,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              hintText: widget.section.placeholder,
              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: _showAiPlaceholder,
            icon: const Icon(
              Icons.auto_awesome_outlined,
              size: 18,
            ),
            label: const Text('Improve with AI'),
          ),
        ],
      ),
    );
  }
}
