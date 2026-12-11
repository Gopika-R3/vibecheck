import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/lean_canvas.dart';

class LeanCanvasLocalStorage {
  static const _storageKey = 'lean_canvas';

  Future<LeanCanvas?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final rawValue = preferences.getString(_storageKey);
    if (rawValue == null) return null;
    return LeanCanvas.fromJson(jsonDecode(rawValue) as Map<String, dynamic>);
  }

  Future<void> save(LeanCanvas canvas) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_storageKey, jsonEncode(canvas.toJson()));
  }

  Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_storageKey);
  }
}
