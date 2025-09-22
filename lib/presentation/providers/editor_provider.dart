import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/editor_state.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_colors.dart';

class EditorNotifier extends Notifier<EditorState> {
  @override
  EditorState build() {
    _initializeState();
    return const EditorState();
  }

  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _initializeState() async {
    final prefs = await SharedPreferences.getInstance();
    final isPremium = prefs.getBool(AppConstants.keyPurchaseCompleted) ?? false;

    state = state.copyWith(
      isPremium: isPremium,
      showWatermark: !isPremium,
    );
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
  }

  void updateBorderRadius(double value) {
    state = state.copyWith(borderRadius: value);
  }

  void updateShadowBlur(double value) {
    state = state.copyWith(shadowBlur: value);
  }

  void updateInset(double value) {
    state = state.copyWith(inset: value);
  }

  // Background
  void updateBackgroundColor(Color color) {
    state = state.copyWith(
      backgroundColor: color,
      useGradient: false,
      backgroundGradient: null,
    );
  }

  void updateBackgroundGradient(Gradient gradient) {
    state = state.copyWith(
      backgroundGradient: gradient,
      useGradient: true,
    );
  }

  // Aspect Ratio
  void updateAspectRatio(double ratio, String name) {
    state = state.copyWith(
      aspectRatio: ratio,
      aspectRatioName: name,
    );
  }

  void selectAspectRatioPreset(AspectRatioPreset preset) {
    updateAspectRatio(preset.ratio, preset.name);
  }

  void selectSocialMediaPreset(SocialMediaPreset preset) {
    updateAspectRatio(preset.aspectRatio, preset.name);
  }

  // Watermark
  void toggleWatermark() {
    if (!state.isPremium) {
      // For free users, watermark can only be temporarily disabled
      state = state.copyWith(showWatermark: !state.showWatermark);
    }
  }

  void resetWatermarkForFreeUser() {
    if (!state.isPremium) {
      state = state.copyWith(showWatermark: true);
    }
  }

  // Premium
  Future<void> upgradeToPremium() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyPurchaseCompleted, true);

    state = state.copyWith(
      isPremium: true,
      showWatermark: false,
    );
  }

  // Reset
  void resetToDefault() {
    state = EditorState(
      selectedImage: state.selectedImage,
      isPremium: state.isPremium,
      showWatermark: state.isPremium ? false : true,
    );
  }

  // Clear
  void clearImage() {
    state = state.copyWith(selectedImage: null);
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

final aspectRatioPresetsProvider = Provider<List<AspectRatioPreset>>((ref) {
  return AspectRatioPreset.values;
});

final socialMediaPresetsProvider = Provider<List<SocialMediaPreset>>((ref) {
  return SocialMediaPreset.presets;
});