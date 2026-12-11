import 'package:flutter/material.dart';

class LeanCanvasToolbar extends StatelessWidget {
  const LeanCanvasToolbar(
      {required this.onSave,
      required this.onExport,
      required this.onPrint,
      required this.onClear,
      super.key});
  final VoidCallback onSave;
  final VoidCallback onExport;
  final VoidCallback onPrint;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 4,
        runSpacing: 4,
        alignment: WrapAlignment.end,
        children: [
          FilledButton.icon(
              onPressed: onSave,
              icon: const Icon(Icons.save_outlined, size: 18),
              label: const Text('Save')),
          _ToolbarAction(
              tooltip: 'Export',
              icon: Icons.ios_share_outlined,
              onPressed: onExport),
          _ToolbarAction(
              tooltip: 'Print', icon: Icons.print_outlined, onPressed: onPrint),
          _ToolbarAction(
              tooltip: 'Clear canvas',
              icon: Icons.delete_outline,
              onPressed: onClear),
        ],
      );
}

class _ToolbarAction extends StatelessWidget {
  const _ToolbarAction(
      {required this.tooltip, required this.icon, required this.onPressed});
  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) =>
      IconButton(tooltip: tooltip, onPressed: onPressed, icon: Icon(icon));
}
