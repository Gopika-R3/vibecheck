import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/swot_analysis.dart';

class SwotLocalStorage {
  static const _storageKey = 'swot_analysis';

  Future<SwotAnalysis?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_storageKey);
    if (value == null) return null;
    return SwotAnalysis.fromJson(jsonDecode(value) as Map<String, dynamic>);
  }

  Future<void> save(SwotAnalysis analysis) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_storageKey, jsonEncode(analysis.toJson()));
  }

  Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_storageKey);
  }
}
