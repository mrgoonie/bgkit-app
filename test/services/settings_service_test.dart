import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bgkit/data/services/settings_service.dart';
import 'package:bgkit/data/models/editor_state.dart';
import 'package:bgkit/core/constants/app_constants.dart';
import 'package:bgkit/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

void main() {
  group('SettingsService Tests', () {
    late SettingsService settingsService;

    setUp(() async {
      // Clear SharedPreferences before each test
      SharedPreferences.setMockInitialValues({});
      settingsService = await SettingsService.getInstance();

      // Clear any existing settings to ensure test isolation
      await settingsService.clearSettings();
    });

    group('Settings Persistence', () {
      test('should save and load default editor state', () async {
        // Create a default state
        const defaultState = EditorState();

        // Save the state
        await settingsService.saveSettings(defaultState);

        // Load the state
        final loadedState = await settingsService.loadSettings();

        // Verify the loaded state matches the saved state
        expect(loadedState.padding, equals(defaultState.padding));
        expect(loadedState.borderRadius, equals(defaultState.borderRadius));
        expect(loadedState.shadowBlur, equals(defaultState.shadowBlur));
        expect(loadedState.inset, equals(defaultState.inset));
        expect(loadedState.aspectRatio, equals(defaultState.aspectRatio));
        expect(loadedState.aspectRatioName, equals(defaultState.aspectRatioName));
      });

      test('should save and load custom editor state values', () async {
        // Create a custom state with specific values
        final customState = EditorState(
          padding: 25.0,
          borderRadius: 15.0,
          shadowBlur: 10.0,
          inset: 5.0,
          backgroundColor: Colors.blue,
          aspectRatio: 1.5,
          aspectRatioName: 'Custom',
        );

        // Save the custom state
        await settingsService.saveSettings(customState);

        // Load the state
        final loadedState = await settingsService.loadSettings();

        // Verify all custom values are preserved
        expect(loadedState.padding, equals(25.0));
        expect(loadedState.borderRadius, equals(15.0));
        expect(loadedState.shadowBlur, equals(10.0));
        expect(loadedState.inset, equals(5.0));
        expect(loadedState.backgroundColor.value, equals(Colors.blue.value));
        expect(loadedState.aspectRatio, equals(1.5));
        expect(loadedState.aspectRatioName, equals('Custom'));
      });

      test('should save and load gradient background', () async {
        // Create a state with gradient background
        const gradient = LinearGradient(
          colors: [Colors.red, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );

        final stateWithGradient = EditorState(
          backgroundGradient: gradient,
          backgroundType: BackgroundType.gradient,
        );

        // Save the state
        await settingsService.saveSettings(stateWithGradient);

        // Load the state
        final loadedState = await settingsService.loadSettings();

        // Verify gradient is preserved
        expect(loadedState.backgroundType, equals(BackgroundType.gradient));
        expect(loadedState.backgroundGradient, isNotNull);

        final loadedGradient = loadedState.backgroundGradient as LinearGradient;
        expect(loadedGradient.colors.length, equals(2));
        expect(loadedGradient.colors[0].value, equals(Colors.red.value));
        expect(loadedGradient.colors[1].value, equals(Colors.blue.value));
      });
    });

    group('Error Handling', () {
      test('should return default state when no saved settings exist', () async {
        // Clear any existing settings
        await settingsService.clearSettings();

        // Load settings (should return default)
        final loadedState = await settingsService.loadSettings();

        // Verify default values
        expect(loadedState.padding, equals(AppConstants.defaultPadding));
        expect(loadedState.borderRadius, equals(AppConstants.defaultBorderRadius));
        expect(loadedState.shadowBlur, equals(AppConstants.defaultShadowBlur));
        expect(loadedState.inset, equals(AppConstants.defaultInset));
        expect(loadedState.backgroundColor, equals(AppColors.backgroundOrange));
        expect(loadedState.aspectRatio, equals(AppConstants.aspectRatioAuto));
        expect(loadedState.aspectRatioName, equals('Auto'));
      });

      test('should handle corrupted settings gracefully', () async {
        // Manually set corrupted JSON in SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('editor_settings', 'invalid json data');

        // Load settings (should return default state without throwing)
        final loadedState = await settingsService.loadSettings();

        // Should return default state
        expect(loadedState.padding, equals(AppConstants.defaultPadding));
        expect(loadedState.borderRadius, equals(AppConstants.defaultBorderRadius));
      });
    });

    group('Clear Settings', () {
      test('should clear saved settings properly', () async {
        // Save a custom state
        const customState = EditorState(padding: 30.0);
        await settingsService.saveSettings(customState);

        // Verify the state was saved
        var loadedState = await settingsService.loadSettings();
        expect(loadedState.padding, equals(30.0));

        // Clear settings
        await settingsService.clearSettings();

        // Load settings again (should return default)
        loadedState = await settingsService.loadSettings();
        expect(loadedState.padding, equals(AppConstants.defaultPadding));
      });
    });

    group('Multiple State Changes', () {
      test('should handle multiple rapid state changes', () async {
        // Save multiple states in sequence
        for (int i = 1; i <= 5; i++) {
          final state = EditorState(padding: i * 10.0);
          await settingsService.saveSettings(state);
        }

        // Load final state
        final loadedState = await settingsService.loadSettings();
        expect(loadedState.padding, equals(50.0)); // Last saved value
      });
    });
  });
}