import 'dart:async';

import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../models/lean_canvas.dart';
import '../services/lean_canvas_local_storage.dart';
import '../widgets/lean_canvas_empty_state.dart';
import '../widgets/lean_canvas_layout.dart';
import '../widgets/lean_canvas_toolbar.dart';

class LeanCanvasScreen extends StatefulWidget {
  const LeanCanvasScreen({super.key});

  @override
  State<LeanCanvasScreen> createState() => _LeanCanvasScreenState();
}

class _LeanCanvasScreenState extends State<LeanCanvasScreen> {
  final _storage = LeanCanvasLocalStorage();

  Timer? _autoSaveTimer;
  LeanCanvas? _canvas;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCanvas();
  }

  Future<void> _loadCanvas() async {
    final canvas = await _storage.load();

    if (!mounted) return;

    setState(() {
      _canvas = canvas;
      _isLoading = false;
    });
  }

  Future<void> _createCanvas() async {
    final canvas = LeanCanvas.empty();

    setState(() {
      _canvas = canvas;
    });

    await _storage.save(canvas);
  }

  void _scheduleAutoSave(LeanCanvas canvas) {
    _autoSaveTimer?.cancel();

    _autoSaveTimer = Timer(
      const Duration(milliseconds: 650),
      () => unawaited(_storage.save(canvas)),
    );
  }

  void _updateSection(
    LeanCanvasSection section,
    String value,
  ) {
    final canvas = _canvas;

    if (canvas == null) return;

    final updated = canvas.update(section, value);

    setState(() {
      _canvas = updated;
    });

    _scheduleAutoSave(updated);
  }

  Future<void> _saveCanvas() async {
    final canvas = _canvas;

    if (canvas == null) return;

    _autoSaveTimer?.cancel();

    await _storage.save(canvas);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lean Canvas saved locally.'),
      ),
    );
  }

  Future<void> _clearCanvas() async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear Lean Canvas?'),
          content: const Text(
            'This will remove the saved Lean Canvas from this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );

    if (shouldClear != true) return;

    _autoSaveTimer?.cancel();

    await _storage.clear();

    if (!mounted) return;

    setState(() {
      _canvas = null;
    });
  }

  void _showComingSoon(String action) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(action),
          content: Text('$action functionality will be available later.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();

    final canvas = _canvas;

    if (canvas != null) {
      unawaited(_storage.save(canvas));
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final canvas = _canvas;

    if (canvas == null) {
      return Scaffold(
        body: AppPage(
          child: LeanCanvasEmptyState(
            onCreate: _createCanvas,
          ),
        ),
      );
    }

    return Scaffold(
      body: AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 720) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: _CanvasHeading(),
                      ),
                      LeanCanvasToolbar(
                        onSave: _saveCanvas,
                        onExport: () => _showComingSoon('Export'),
                        onPrint: () => _showComingSoon('Print'),
                        onClear: _clearCanvas,
                      ),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _CanvasHeading(),
                    const SizedBox(height: 16),
                    LeanCanvasToolbar(
                      onSave: _saveCanvas,
                      onExport: () => _showComingSoon('Export'),
                      onPrint: () => _showComingSoon('Print'),
                      onClear: _clearCanvas,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 28),

            // The Lean Canvas itself.
            // No metadata fields, no fake business information,
            // and no additional framework sections.
            LeanCanvasLayout(
              canvas: canvas,
              onSectionChanged: _updateSection,
            ),
          ],
        ),
      ),
    );
  }
}

class _CanvasHeading extends StatelessWidget {
  const _CanvasHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lean Canvas',
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 6),
        Text(
          'A focused view of your business model.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
