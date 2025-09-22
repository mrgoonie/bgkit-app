import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UsageAnalyticsService {
  static const String _keyBackgroundUsage = 'background_usage';
  static UsageAnalyticsService? _instance;
  SharedPreferences? _prefs;
  Map<String, int> _backgroundUsage = {};

  UsageAnalyticsService._();

  static Future<UsageAnalyticsService> getInstance() async {
    _instance ??= UsageAnalyticsService._();
    _instance!._prefs ??= await SharedPreferences.getInstance();
    await _instance!._loadUsageData();
    return _instance!;
  }

  Future<void> _loadUsageData() async {
    try {
      final usageJson = _prefs!.getString(_keyBackgroundUsage);
      if (usageJson != null) {
        final usageMap = jsonDecode(usageJson) as Map<String, dynamic>;
        _backgroundUsage = usageMap.map((key, value) => MapEntry(key, value as int));
      }
    } catch (e) {
      // If loading fails, start with empty usage data
      _backgroundUsage = {};
    }
  }

  Future<void> _saveUsageData() async {
    try {
      final usageJson = jsonEncode(_backgroundUsage);
      await _prefs!.setString(_keyBackgroundUsage, usageJson);
    } catch (e) {
      // Silently fail
    }
  }

  Future<void> recordBackgroundUsage(String backgroundId) async {
    _backgroundUsage[backgroundId] = (_backgroundUsage[backgroundId] ?? 0) + 1;
    await _saveUsageData();
  }

  List<String> getMostUsedBackgrounds({int limit = 10}) {
    final sortedEntries = _backgroundUsage.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sortedEntries
        .take(limit)
        .map((entry) => entry.key)
        .toList();
  }

  int getBackgroundUsageCount(String backgroundId) {
    return _backgroundUsage[backgroundId] ?? 0;
  }

  Future<void> clearUsageData() async {
    _backgroundUsage.clear();
    await _saveUsageData();
  }
}