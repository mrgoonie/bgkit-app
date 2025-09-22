import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/editor_state.dart';

class SettingsService {
  static const String _keyEditorSettings = 'editor_settings';
  static SettingsService? _instance;
  SharedPreferences? _prefs;

  SettingsService._();

  static Future<SettingsService> getInstance() async {
    _instance ??= SettingsService._();
    _instance!._prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  Future<EditorState> loadSettings() async {
    try {
      final settingsJson = _prefs!.getString(_keyEditorSettings);
      if (settingsJson != null) {
        final settingsMap = jsonDecode(settingsJson) as Map<String, dynamic>;
        return EditorState.fromJson(settingsMap);
      }
    } catch (e) {
      // If loading fails, return default settings
      print('Error loading settings: $e');
    }

    return const EditorState();
  }

  Future<void> saveSettings(EditorState state) async {
    try {
      final settingsJson = jsonEncode(state.toJson());
      await _prefs!.setString(_keyEditorSettings, settingsJson);
    } catch (e) {
      print('Error saving settings: $e');
    }
  }

  Future<void> clearSettings() async {
    try {
      await _prefs!.remove(_keyEditorSettings);
    } catch (e) {
      print('Error clearing settings: $e');
    }
  }
}