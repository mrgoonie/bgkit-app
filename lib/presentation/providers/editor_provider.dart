import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/editor_state.dart';
import '../../data/models/gradient_registry.dart';
import '../../data/services/settings_service.dart';
import '../../data/services/usage_analytics_service.dart';
import '../../core/constants/app_colors.dart';

class EditorNotifier extends Notifier<EditorState> {
  SettingsService? _settingsService;
  UsageAnalyticsService? _usageService;

  @override
  EditorState build() {
    _initializeState();
    return const EditorState();
  }

  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _initializeState() async {
    try {
      _settingsService = await SettingsService.getInstance();
      _usageService = await UsageAnalyticsService.getInstance();
      final savedState = await _settingsService!.loadSettings();
      state = savedState;
    } catch (e) {
      print('Error initializing settings: $e');
    }
  }

  Future<void> _saveSettings() async {
    try {
      if (_settingsService != null) {
        await _settingsService!.saveSettings(state);
      }
    } catch (e) {
      print('Error saving settings: $e');
    }
  }

  // Image Selection
  Future<void> selectImageFromGallery() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 2048,
        maxHeight: 2048,
        imageQuality: 90,
      );

      if (image != null) {
        state = state.copyWith(
          selectedImage: File(image.path),
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to select image: ${e.toString()}',
      );
    }
  }

  // Canvas Properties
  void updatePadding(double value) {
    state = state.copyWith(padding: value);
    _saveSettings();
  }

  void updateBorderRadius(double value) {
    state = state.copyWith(borderRadius: value);
    _saveSettings();
  }

  void updateShadowBlur(double value) {
    state = state.copyWith(shadowBlur: value);
    _saveSettings();
  }

  void updateInset(double value) {
    state = state.copyWith(inset: value);
    _saveSettings();
  }

  // Background
  void updateBackgroundColor(Color color) {
    state = state.copyWith(
      backgroundColor: color,
      backgroundType: BackgroundType.color,
      backgroundGradient: null,
      backgroundImagePath: null,
    );
    _saveSettings();
  }

  void updateBackgroundGradient(Gradient gradient) {
    state = state.copyWith(
      backgroundGradient: gradient,
      backgroundType: BackgroundType.gradient,
      backgroundImagePath: null,
    );
    _saveSettings();

    // Track gradient usage
    final gradientId = GradientRegistry.getGradientId(gradient);
    if (gradientId != null && _usageService != null) {
      _usageService!.recordBackgroundUsage(gradientId);
    }
  }

  void updateBackgroundImage(String imagePath) {
    state = state.copyWith(
      backgroundImagePath: imagePath,
      backgroundType: BackgroundType.image,
      backgroundGradient: null,
    );
    _saveSettings();
  }

  // Aspect Ratio
  void updateAspectRatio(double ratio, String name) {
    state = state.copyWith(
      aspectRatio: ratio,
      aspectRatioName: name,
    );
    _saveSettings();
  }

  void selectAspectRatioPreset(AspectRatioPreset preset) {
    updateAspectRatio(preset.ratio, preset.name);
  }

  void selectSocialMediaPreset(SocialMediaPreset preset) {
    updateAspectRatio(preset.aspectRatio, preset.name);
  }


  // Reset
  void resetToDefault() {
    state = EditorState(
      selectedImage: state.selectedImage,
    );
  }

  // Clear
  void clearImage() {
    state = state.copyWith(selectedImage: null);
  }

  // Set shared image from external sources
  void setSharedImage(File imageFile) {
    state = state.copyWith(
      selectedImage: imageFile,
      isLoading: false,
      errorMessage: null,
    );
  }

  // Error handling
  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

// Providers
final editorProvider = NotifierProvider<EditorNotifier, EditorState>(() {
  return EditorNotifier();
});

// Computed providers
final hasImageSelectedProvider = Provider<bool>((ref) {
  final editorState = ref.watch(editorProvider);
  return editorState.selectedImage != null;
});

final canExportProvider = Provider<bool>((ref) {
  final editorState = ref.watch(editorProvider);
  return editorState.selectedImage != null && !editorState.isLoading;
});

final backgroundColorListProvider = Provider<List<Color>>((ref) {
  return AppColors.getBackgroundColors();
});

final backgroundGradientListProvider = Provider<List<Gradient>>((ref) {
  return AppColors.getGradientBackgrounds();
});

final backgroundImageListProvider = Provider<List<String>>((ref) {
  return AppColors.getBackgroundImages();
});

final aspectRatioPresetsProvider = Provider<List<AspectRatioPreset>>((ref) {
  return AspectRatioPreset.values;
});

final socialMediaPresetsProvider = Provider<List<SocialMediaPreset>>((ref) {
  return SocialMediaPreset.presets;
});

final mostUsedGradientsProvider = FutureProvider<List<GradientInfo>>((ref) async {
  final usageService = await UsageAnalyticsService.getInstance();
  final mostUsedIds = usageService.getMostUsedBackgrounds(limit: 10);

  final List<GradientInfo> result = [];
  for (final id in mostUsedIds) {
    final gradientInfo = GradientRegistry.getGradientById(id);
    if (gradientInfo != null) {
      result.add(gradientInfo);
    }
  }

  // If we have less than 10 used gradients, fill with default gradients
  if (result.length < 10) {
    final allGradients = GradientRegistry.getAllGradients();
    final usedIds = mostUsedIds.toSet();

    for (final gradient in allGradients) {
      if (!usedIds.contains(gradient.id) && result.length < 10) {
        result.add(gradient);
      }
    }
  }

  return result;
});