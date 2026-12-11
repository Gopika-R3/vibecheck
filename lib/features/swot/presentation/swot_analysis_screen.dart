import 'dart:async';

import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../../lean_canvas/widgets/lean_canvas_toolbar.dart';
import '../models/swot_analysis.dart';
import '../services/swot_local_storage.dart';
import '../widgets/swot_canvas_layout.dart';

class SwotAnalysisScreen extends StatefulWidget {
  const SwotAnalysisScreen({super.key});

  @override
  State<SwotAnalysisScreen> createState() => _SwotAnalysisScreenState();
}

class _SwotAnalysisScreenState extends State<SwotAnalysisScreen> {
  final _storage = SwotLocalStorage();
  Timer? _autoSaveTimer;
  late SwotAnalysis _analysis;
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadAnalysis();
  }

  Future<void> _loadAnalysis() async {
    final stored = await _storage.load();
    if (!mounted) return;
    setState(() {
      _analysis = stored ?? SwotAnalysis.empty();
      _isLoading = false;
    });
  }

  void _scheduleAutoSave(SwotAnalysis analysis) {
    _autoSaveTimer?.cancel();
    setState(() => _isSaving = true);
    _autoSaveTimer = Timer(const Duration(milliseconds: 650), () async {
      await _storage.save(analysis);
      if (mounted && identical(_analysis, analysis)) {
        setState(() => _isSaving = false);
      }
    });
  }

  void _updateQuadrant(SwotQuadrant quadrant, String value) {
    final updated = _analysis.update(quadrant, value);
    setState(() => _analysis = updated);
    _scheduleAutoSave(updated);
  }

  Future<void> _save() async {
    _autoSaveTimer?.cancel();
    setState(() => _isSaving = true);
    await _storage.save(_analysis);
    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SWOT Analysis saved locally.')));
  }

  Future<void> _clear() async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear SWOT Analysis?'),
        content: const Text(
            'This removes your locally saved SWOT content from this device.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Clear'))
        ],
      ),
    );
    if (shouldClear != true) return;
    _autoSaveTimer?.cancel();
    await _storage.clear();
    if (!mounted) return;
    setState(() {
      _analysis = SwotAnalysis.empty();
      _isSaving = false;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('SWOT Analysis cleared.')));
  }

  void _showComingSoon(String action) => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
            title: Text(action),
            content: const Text('Coming soon'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Got it'))
            ]),
      );

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    if (!_isLoading) unawaited(_storage.save(_analysis));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: AppPage(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          LayoutBuilder(
            builder: (context, constraints) => constraints.maxWidth >= 720
                ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(child: const _Heading()),
                    _ToolbarWithStatus(
                        isSaving: _isSaving,
                        onSave: _save,
                        onExport: () => _showComingSoon('Export'),
                        onPrint: () => _showComingSoon('Print'),
                        onClear: _clear)
                  ])
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        const _Heading(),
                        const SizedBox(height: 14),
                        _ToolbarWithStatus(
                            isSaving: _isSaving,
                            onSave: _save,
                            onExport: () => _showComingSoon('Export'),
                            onPrint: () => _showComingSoon('Print'),
                            onClear: _clear)
                      ]),
          ),
          const SizedBox(height: 26),
          SwotCanvasLayout(
              analysis: _analysis, onValueChanged: _updateQuadrant),
        ]),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading();
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('SWOT Analysis', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 6),
        Text(
            'Examine the internal and external factors shaping your next decision.',
            style: Theme.of(context).textTheme.bodyMedium)
      ]);
}

class _ToolbarWithStatus extends StatelessWidget {
  const _ToolbarWithStatus(
      {required this.isSaving,
      required this.onSave,
      required this.onExport,
      required this.onPrint,
      required this.onClear});
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onExport;
  final VoidCallback onPrint;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        LeanCanvasToolbar(
            onSave: onSave,
            onExport: onExport,
            onPrint: onPrint,
            onClear: onClear),
        const SizedBox(height: 6),
        AnimatedSwitcher(
            duration: const Duration(milliseconds: 160),
            child: Text(isSaving ? 'Saving locally...' : 'Saved locally',
                key: ValueKey(isSaving),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 12))),
      ]);
}
