import 'package:flutter/material.dart';

import '../../../widgets/surface_card.dart';
import '../models/swot_analysis.dart';

class SwotQuadrantCard extends StatefulWidget {
  const SwotQuadrantCard(
      {required this.quadrant,
      required this.value,
      required this.onValueChanged,
      super.key});
  final SwotQuadrant quadrant;
  final String value;
  final ValueChanged<String> onValueChanged;

  @override
  State<SwotQuadrantCard> createState() => _SwotQuadrantCardState();
}

class _SwotQuadrantCardState extends State<SwotQuadrantCard> {
  late final TextEditingController _controller;
  late String _savedValue;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _savedValue = widget.value;
    _controller = TextEditingController(text: widget.value)
      ..addListener(_autoSave);
  }

  @override
  void didUpdateWidget(covariant SwotQuadrantCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEditing && widget.value != oldWidget.value) {
      _savedValue = widget.value;
      _controller.value = TextEditingValue(
          text: widget.value,
          selection: TextSelection.collapsed(offset: widget.value.length));
    }
  }

  Color get _accent => switch (widget.quadrant) {
        SwotQuadrant.strengths => const Color(0xFF75D9C2),
        SwotQuadrant.weaknesses => const Color(0xFFF6B26B),
        SwotQuadrant.opportunities => const Color(0xFF8CB4FF),
        SwotQuadrant.threats => const Color(0xFFFF9A9A),
      };

  void _autoSave() => widget.onValueChanged(_controller.text);

  void _save() => setState(() {
        _savedValue = _controller.text;
        _isEditing = false;
      });

  void _cancel() {
    _controller.text = _savedValue;
    setState(() => _isEditing = false);
  }

  void _showAiPlaceholder() => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Row(children: [
            Icon(Icons.auto_awesome_outlined),
            SizedBox(width: 10),
            Text('Improve with AI')
          ]),
          content:
              const Text('AI assistance will be connected in a future update.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Got it'))
          ],
        ),
      );

  @override
  void dispose() {
    _controller.removeListener(_autoSave);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SurfaceCard(
        padding: const EdgeInsets.all(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: _isEditing ? const EdgeInsets.all(2) : EdgeInsets.zero,
          decoration: BoxDecoration(
              border: _isEditing
                  ? Border.all(color: _accent.withValues(alpha: .72))
                  : null,
              borderRadius: BorderRadius.circular(16)),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: _accent.withValues(alpha: .14),
                      borderRadius: BorderRadius.circular(14)),
                  child: Text(widget.quadrant.indicator,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(color: _accent))),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(widget.quadrant.title,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 3),
                    Text(widget.quadrant.description,
                        style: Theme.of(context).textTheme.bodyMedium)
                  ])),
              IconButton(
                  onPressed: _isEditing
                      ? _cancel
                      : () => setState(() => _isEditing = true),
                  icon: Icon(_isEditing ? Icons.close : Icons.edit_outlined),
                  tooltip: _isEditing ? 'Cancel editing' : 'Edit section'),
            ]),
            const SizedBox(height: 18),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 180),
              crossFadeState: _isEditing
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: _ReadOnlyValue(
                  value: _controller.text,
                  placeholder: widget.quadrant.placeholder),
              secondChild: TextField(
                  controller: _controller,
                  minLines: 7,
                  maxLines: null,
                  autofocus: true,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(
                      hintText: widget.quadrant.placeholder,
                      alignLabelWithHint: true)),
            ),
            const SizedBox(height: 14),
            Wrap(spacing: 8, runSpacing: 8, children: [
              OutlinedButton.icon(
                  onPressed: _showAiPlaceholder,
                  icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                  label: const Text('Improve with AI')),
              if (_isEditing) ...[
                TextButton(onPressed: _cancel, child: const Text('Cancel')),
                FilledButton(onPressed: _save, child: const Text('Save'))
              ],
            ]),
          ]),
        ),
      );
}

class _ReadOnlyValue extends StatelessWidget {
  const _ReadOnlyValue({required this.value, required this.placeholder});
  final String value;
  final String placeholder;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 154),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: .45),
            borderRadius: BorderRadius.circular(14)),
        child: Text(value.isEmpty ? placeholder : value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontStyle:
                    value.isEmpty ? FontStyle.italic : FontStyle.normal)),
      );
}
