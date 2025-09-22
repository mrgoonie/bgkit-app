import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:bgkit/data/models/editor_state.dart';
import 'package:bgkit/core/constants/app_constants.dart';
import 'package:bgkit/core/constants/app_colors.dart';

void main() {
  group('EditorState Tests', () {
    group('Default Constructor', () {
      test('should create state with default values', () {
        const state = EditorState();

        expect(state.selectedImage, isNull);
        expect(state.isLoading, isFalse);
        expect(state.padding, equals(AppConstants.defaultPadding));
        expect(state.borderRadius, equals(AppConstants.defaultBorderRadius));
        expect(state.shadowBlur, equals(AppConstants.defaultShadowBlur));
        expect(state.inset, equals(AppConstants.defaultInset));
        expect(state.backgroundColor, equals(AppColors.backgroundOrange));
        expect(state.backgroundGradient, isNull);
        expect(state.backgroundImagePath, isNull);
        expect(state.backgroundType, equals(BackgroundType.color));
        expect(state.aspectRatio, equals(AppConstants.aspectRatioAuto));
        expect(state.aspectRatioName, equals('Auto'));
        expect(state.errorMessage, isNull);
      });
    });

    group('Copy With', () {
      test('should copy state with modified values', () {
        const originalState = EditorState();

        final modifiedState = originalState.copyWith(
          padding: 25.0,
          borderRadius: 15.0,
          backgroundColor: Colors.blue,
          aspectRatioName: 'Custom',
        );

        // Modified values should change
        expect(modifiedState.padding, equals(25.0));
        expect(modifiedState.borderRadius, equals(15.0));
        expect(modifiedState.backgroundColor, equals(Colors.blue));
        expect(modifiedState.aspectRatioName, equals('Custom'));

        // Unchanged values should remain the same
        expect(modifiedState.shadowBlur, equals(originalState.shadowBlur));
        expect(modifiedState.inset, equals(originalState.inset));
        expect(modifiedState.backgroundType, equals(originalState.backgroundType));
        expect(modifiedState.aspectRatio, equals(originalState.aspectRatio));
      });

      test('should maintain original state when copying with null values', () {
        const originalState = EditorState(
          padding: 30.0,
          borderRadius: 20.0,
        );

        final copiedState = originalState.copyWith();

        expect(copiedState.padding, equals(30.0));
        expect(copiedState.borderRadius, equals(20.0));
      });
    });

    group('JSON Serialization', () {
      test('should serialize state to JSON correctly', () {
        const state = EditorState(
          padding: 25.0,
          borderRadius: 15.0,
          shadowBlur: 10.0,
          inset: 5.0,
          backgroundColor: Colors.red,
          aspectRatio: 1.5,
          aspectRatioName: 'Custom',
          backgroundType: BackgroundType.color,
        );

        final json = state.toJson();

        expect(json['padding'], equals(25.0));
        expect(json['borderRadius'], equals(15.0));
        expect(json['shadowBlur'], equals(10.0));
        expect(json['inset'], equals(5.0));
        expect(json['backgroundColor'], equals(Colors.red.toARGB32()));
        expect(json['aspectRatio'], equals(1.5));
        expect(json['aspectRatioName'], equals('Custom'));
        expect(json['backgroundType'], equals(BackgroundType.color.index));
        expect(json['backgroundGradient'], isNull);
        expect(json['backgroundImagePath'], isNull);
      });

      test('should serialize linear gradient correctly', () {
        const gradient = LinearGradient(
          colors: [Colors.red, Colors.blue],
          stops: [0.0, 1.0],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );

        const state = EditorState(
          backgroundGradient: gradient,
          backgroundType: BackgroundType.gradient,
        );

        final json = state.toJson();
        final gradientJson = json['backgroundGradient'] as Map<String, dynamic>;

        expect(gradientJson['type'], equals('linear'));
        expect(gradientJson['colors'], equals([Colors.red.toARGB32(), Colors.blue.toARGB32()]));
        expect(gradientJson['stops'], equals([0.0, 1.0]));
        expect(gradientJson['begin'], equals([-1.0, -1.0])); // topLeft
        expect(gradientJson['end'], equals([1.0, 1.0])); // bottomRight
      });

      test('should serialize radial gradient correctly', () {
        const gradient = RadialGradient(
          colors: [Colors.yellow, Colors.orange],
          stops: [0.0, 1.0],
          center: Alignment.center,
          radius: 0.8,
        );

        const state = EditorState(
          backgroundGradient: gradient,
          backgroundType: BackgroundType.gradient,
        );

        final json = state.toJson();
        final gradientJson = json['backgroundGradient'] as Map<String, dynamic>;

        expect(gradientJson['type'], equals('radial'));
        expect(gradientJson['colors'], equals([Colors.yellow.toARGB32(), Colors.orange.toARGB32()]));
        expect(gradientJson['stops'], equals([0.0, 1.0]));
        expect(gradientJson['center'], equals([0.0, 0.0])); // center
        expect(gradientJson['radius'], equals(0.8));
      });
    });

    group('JSON Deserialization', () {
      test('should deserialize state from JSON correctly', () {
        final json = {
          'padding': 25.0,
          'borderRadius': 15.0,
          'shadowBlur': 10.0,
          'inset': 5.0,
          'backgroundColor': Colors.red.toARGB32(),
          'aspectRatio': 1.5,
          'aspectRatioName': 'Custom',
          'backgroundType': BackgroundType.color.index,
          'backgroundGradient': null,
          'backgroundImagePath': null,
        };

        final state = EditorState.fromJson(json);

        expect(state.padding, equals(25.0));
        expect(state.borderRadius, equals(15.0));
        expect(state.shadowBlur, equals(10.0));
        expect(state.inset, equals(5.0));
        expect(state.backgroundColor.value, equals(Colors.red.value));
        expect(state.aspectRatio, equals(1.5));
        expect(state.aspectRatioName, equals('Custom'));
        expect(state.backgroundType, equals(BackgroundType.color));
        expect(state.backgroundGradient, isNull);
        expect(state.backgroundImagePath, isNull);
      });

      test('should deserialize linear gradient correctly', () {
        final json = {
          'padding': AppConstants.defaultPadding,
          'borderRadius': AppConstants.defaultBorderRadius,
          'shadowBlur': AppConstants.defaultShadowBlur,
          'inset': AppConstants.defaultInset,
          'backgroundColor': Colors.white.toARGB32(),
          'aspectRatio': AppConstants.aspectRatioAuto,
          'aspectRatioName': 'Auto',
          'backgroundType': BackgroundType.gradient.index,
          'backgroundGradient': {
            'type': 'linear',
            'colors': [Colors.red.toARGB32(), Colors.blue.toARGB32()],
            'stops': [0.0, 1.0],
            'begin': [-1.0, -1.0],
            'end': [1.0, 1.0],
          },
          'backgroundImagePath': null,
        };

        final state = EditorState.fromJson(json);

        expect(state.backgroundType, equals(BackgroundType.gradient));
        expect(state.backgroundGradient, isNotNull);

        final gradient = state.backgroundGradient as LinearGradient;
        expect(gradient.colors.map((c) => c.value), equals([Colors.red.value, Colors.blue.value]));
        expect(gradient.stops, equals([0.0, 1.0]));
        expect(gradient.begin, equals(const Alignment(-1.0, -1.0)));
        expect(gradient.end, equals(const Alignment(1.0, 1.0)));
      });

      test('should deserialize radial gradient correctly', () {
        final json = {
          'padding': AppConstants.defaultPadding,
          'borderRadius': AppConstants.defaultBorderRadius,
          'shadowBlur': AppConstants.defaultShadowBlur,
          'inset': AppConstants.defaultInset,
          'backgroundColor': Colors.white.toARGB32(),
          'aspectRatio': AppConstants.aspectRatioAuto,
          'aspectRatioName': 'Auto',
          'backgroundType': BackgroundType.gradient.index,
          'backgroundGradient': {
            'type': 'radial',
            'colors': [Colors.yellow.toARGB32(), Colors.orange.toARGB32()],
            'stops': [0.0, 1.0],
            'center': [0.0, 0.0],
            'radius': 0.8,
          },
          'backgroundImagePath': null,
        };

        final state = EditorState.fromJson(json);

        expect(state.backgroundType, equals(BackgroundType.gradient));
        expect(state.backgroundGradient, isNotNull);

        final gradient = state.backgroundGradient as RadialGradient;
        expect(gradient.colors.map((c) => c.value), equals([Colors.yellow.value, Colors.orange.value]));
        expect(gradient.stops, equals([0.0, 1.0]));
        expect(gradient.center, equals(Alignment.center));
        expect(gradient.radius, equals(0.8));
      });

      test('should use default values for missing JSON fields', () {
        final json = <String, dynamic>{}; // Empty JSON

        final state = EditorState.fromJson(json);

        expect(state.padding, equals(AppConstants.defaultPadding));
        expect(state.borderRadius, equals(AppConstants.defaultBorderRadius));
        expect(state.shadowBlur, equals(AppConstants.defaultShadowBlur));
        expect(state.inset, equals(AppConstants.defaultInset));
        expect(state.backgroundColor, equals(AppColors.backgroundOrange));
        expect(state.aspectRatio, equals(AppConstants.aspectRatioAuto));
        expect(state.aspectRatioName, equals('Auto'));
        expect(state.backgroundType, equals(BackgroundType.color));
      });

      test('should handle invalid JSON data gracefully', () {
        final json = {
          'padding': 'invalid', // Should fallback to default
          'borderRadius': null, // Should fallback to default
          'shadowBlur': -1.0, // Should still be assigned even if negative
          'backgroundColor': 'not_a_color', // Should fallback to default
          'backgroundType': 999, // Should fallback to first enum value
        };

        final state = EditorState.fromJson(json);

        expect(state.padding, equals(AppConstants.defaultPadding));
        expect(state.borderRadius, equals(AppConstants.defaultBorderRadius));
        expect(state.shadowBlur, equals(-1.0)); // Invalid values are still accepted
        expect(state.backgroundColor, equals(AppColors.backgroundOrange));
        expect(state.backgroundType, equals(BackgroundType.color));
      });
    });

    group('Round Trip Serialization', () {
      test('should maintain data integrity through serialize->deserialize cycle', () {
        const originalState = EditorState(
          padding: 25.0,
          borderRadius: 15.0,
          shadowBlur: 10.0,
          inset: 5.0,
          backgroundColor: Colors.purple,
          aspectRatio: 1.5,
          aspectRatioName: 'Custom',
          backgroundType: BackgroundType.color,
        );

        final json = originalState.toJson();
        final restoredState = EditorState.fromJson(json);

        expect(restoredState.padding, equals(originalState.padding));
        expect(restoredState.borderRadius, equals(originalState.borderRadius));
        expect(restoredState.shadowBlur, equals(originalState.shadowBlur));
        expect(restoredState.inset, equals(originalState.inset));
        expect(restoredState.backgroundColor.value, equals(originalState.backgroundColor.value));
        expect(restoredState.aspectRatio, equals(originalState.aspectRatio));
        expect(restoredState.aspectRatioName, equals(originalState.aspectRatioName));
        expect(restoredState.backgroundType, equals(originalState.backgroundType));
      });

      test('should maintain gradient data through serialize->deserialize cycle', () {
        const gradient = LinearGradient(
          colors: [Colors.green, Colors.yellow, Colors.red],
          stops: [0.0, 0.5, 1.0],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );

        const originalState = EditorState(
          backgroundGradient: gradient,
          backgroundType: BackgroundType.gradient,
        );

        final json = originalState.toJson();
        final restoredState = EditorState.fromJson(json);

        expect(restoredState.backgroundType, equals(BackgroundType.gradient));
        expect(restoredState.backgroundGradient, isNotNull);

        final restoredGradient = restoredState.backgroundGradient as LinearGradient;
        expect(restoredGradient.colors.map((c) => c.value), equals(gradient.colors.map((c) => c.value)));
        expect(restoredGradient.stops, equals(gradient.stops));
        expect(restoredGradient.begin, equals(gradient.begin));
        expect(restoredGradient.end, equals(gradient.end));
      });
    });
  });

  group('Enum Tests', () {
    group('AspectRatioPreset', () {
      test('should have correct values', () {
        expect(AspectRatioPreset.auto.name, equals('Auto'));
        expect(AspectRatioPreset.auto.ratio, equals(AppConstants.aspectRatioAuto));

        expect(AspectRatioPreset.square.name, equals('1:1'));
        expect(AspectRatioPreset.square.ratio, equals(AppConstants.aspectRatio1x1));

        expect(AspectRatioPreset.landscape.name, equals('4:3'));
        expect(AspectRatioPreset.landscape.ratio, equals(AppConstants.aspectRatio4x3));

        expect(AspectRatioPreset.widescreen.name, equals('16:9'));
        expect(AspectRatioPreset.widescreen.ratio, equals(AppConstants.aspectRatio16x9));
      });
    });

    group('BackgroundType', () {
      test('should have correct enum values', () {
        expect(BackgroundType.values.length, equals(3));
        expect(BackgroundType.values.contains(BackgroundType.color), isTrue);
        expect(BackgroundType.values.contains(BackgroundType.gradient), isTrue);
        expect(BackgroundType.values.contains(BackgroundType.image), isTrue);
      });
    });

    group('SocialMediaPreset', () {
      test('should have predefined presets with correct values', () {
        expect(SocialMediaPreset.presets.length, equals(4));

        final facebookPost = SocialMediaPreset.presets[0];
        expect(facebookPost.name, equals('Facebook Post'));
        expect(facebookPost.aspectRatio, equals(1.0));
        expect(facebookPost.description, equals('1080x1080'));

        final instagramStory = SocialMediaPreset.presets[1];
        expect(instagramStory.name, equals('Instagram Story'));
        expect(instagramStory.aspectRatio, equals(9.0 / 16.0));
        expect(instagramStory.description, equals('1080x1920'));

        final youtubeThumbnail = SocialMediaPreset.presets[2];
        expect(youtubeThumbnail.name, equals('YouTube Thumbnail'));
        expect(youtubeThumbnail.aspectRatio, equals(16.0 / 9.0));
        expect(youtubeThumbnail.description, equals('1280x720'));

        final pinterestPin = SocialMediaPreset.presets[3];
        expect(pinterestPin.name, equals('Pinterest Pin'));
        expect(pinterestPin.aspectRatio, equals(2.0 / 3.0));
        expect(pinterestPin.description, equals('1000x1500'));
      });
    });
  });
}