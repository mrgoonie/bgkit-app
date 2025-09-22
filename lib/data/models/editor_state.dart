import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_colors.dart';

class EditorState {
  // Image
  final File? selectedImage;
  final bool isLoading;

  // Canvas Properties
  final double padding;
  final double borderRadius;
  final double shadowBlur;
  final double inset;

  // Background
  final Color backgroundColor;
  final Gradient? backgroundGradient;
  final String? backgroundImagePath;
  final BackgroundType backgroundType;

  // Aspect Ratio
  final double aspectRatio;
  final String aspectRatioName;

  // UI State
  final String? errorMessage;

  const EditorState({
    this.selectedImage,
    this.isLoading = false,
    this.padding = AppConstants.defaultPadding,
    this.borderRadius = AppConstants.defaultBorderRadius,
    this.shadowBlur = AppConstants.defaultShadowBlur,
    this.inset = AppConstants.defaultInset,
    this.backgroundColor = AppColors.backgroundOrange,
    this.backgroundGradient,
    this.backgroundImagePath,
    this.backgroundType = BackgroundType.color,
    this.aspectRatio = AppConstants.aspectRatioAuto,
    this.aspectRatioName = 'Auto',
    this.errorMessage,
  });

  EditorState copyWith({
    File? selectedImage,
    bool? isLoading,
    double? padding,
    double? borderRadius,
    double? shadowBlur,
    double? inset,
    Color? backgroundColor,
    Gradient? backgroundGradient,
    String? backgroundImagePath,
    BackgroundType? backgroundType,
    double? aspectRatio,
    String? aspectRatioName,
    String? errorMessage,
  }) {
    return EditorState(
      selectedImage: selectedImage ?? this.selectedImage,
      isLoading: isLoading ?? this.isLoading,
      padding: padding ?? this.padding,
      borderRadius: borderRadius ?? this.borderRadius,
      shadowBlur: shadowBlur ?? this.shadowBlur,
      inset: inset ?? this.inset,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
      backgroundImagePath: backgroundImagePath ?? this.backgroundImagePath,
      backgroundType: backgroundType ?? this.backgroundType,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      aspectRatioName: aspectRatioName ?? this.aspectRatioName,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

enum AspectRatioPreset {
  auto('Auto', AppConstants.aspectRatioAuto),
  square('1:1', AppConstants.aspectRatio1x1),
  landscape('4:3', AppConstants.aspectRatio4x3),
  widescreen('16:9', AppConstants.aspectRatio16x9);

  const AspectRatioPreset(this.name, this.ratio);

  final String name;
  final double ratio;
}

enum BackgroundType {
  color,
  gradient,
  image,
}

class SocialMediaPreset {
  final String name;
  final double aspectRatio;
  final String description;

  const SocialMediaPreset({
    required this.name,
    required this.aspectRatio,
    required this.description,
  });

  static const List<SocialMediaPreset> presets = [
    SocialMediaPreset(
      name: 'Facebook Post',
      aspectRatio: 1.0,
      description: '1080x1080',
    ),
    SocialMediaPreset(
      name: 'Instagram Story',
      aspectRatio: 9.0 / 16.0,
      description: '1080x1920',
    ),
    SocialMediaPreset(
      name: 'YouTube Thumbnail',
      aspectRatio: 16.0 / 9.0,
      description: '1280x720',
    ),
    SocialMediaPreset(
      name: 'Pinterest Pin',
      aspectRatio: 2.0 / 3.0,
      description: '1000x1500',
    ),
  ];
}