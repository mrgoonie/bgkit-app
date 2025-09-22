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

  Map<String, dynamic> toJson() {
    return {
      'padding': padding,
      'borderRadius': borderRadius,
      'shadowBlur': shadowBlur,
      'inset': inset,
      'backgroundColor': backgroundColor.toARGB32(),
      'backgroundGradient': backgroundGradient != null
          ? _gradientToJson(backgroundGradient!)
          : null,
      'backgroundImagePath': backgroundImagePath,
      'backgroundType': backgroundType.index,
      'aspectRatio': aspectRatio,
      'aspectRatioName': aspectRatioName,
    };
  }

  factory EditorState.fromJson(Map<String, dynamic> json) {
    return EditorState(
      padding: _parseDouble(json['padding']) ?? AppConstants.defaultPadding,
      borderRadius: _parseDouble(json['borderRadius']) ?? AppConstants.defaultBorderRadius,
      shadowBlur: _parseDouble(json['shadowBlur']) ?? AppConstants.defaultShadowBlur,
      inset: _parseDouble(json['inset']) ?? AppConstants.defaultInset,
      backgroundColor: _parseColor(json['backgroundColor']) ?? AppColors.backgroundOrange,
      backgroundGradient: json['backgroundGradient'] != null
          ? _gradientFromJson(json['backgroundGradient'] as Map<String, dynamic>)
          : null,
      backgroundImagePath: json['backgroundImagePath'] as String?,
      backgroundType: _parseBackgroundType(json['backgroundType']),
      aspectRatio: _parseDouble(json['aspectRatio']) ?? AppConstants.aspectRatioAuto,
      aspectRatioName: json['aspectRatioName'] as String? ?? 'Auto',
    );
  }

  static double? _parseDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    return null;
  }

  static Color? _parseColor(dynamic value) {
    if (value is int) {
      return Color(value);
    }
    return null;
  }

  static BackgroundType _parseBackgroundType(dynamic value) {
    if (value is int && value >= 0 && value < BackgroundType.values.length) {
      return BackgroundType.values[value];
    }
    return BackgroundType.color;
  }

  static Map<String, dynamic> _gradientToJson(Gradient gradient) {
    if (gradient is LinearGradient) {
      return {
        'type': 'linear',
        'colors': gradient.colors.map((c) => c.toARGB32()).toList(),
        'stops': gradient.stops,
        'begin': [(gradient.begin as Alignment).x, (gradient.begin as Alignment).y],
        'end': [(gradient.end as Alignment).x, (gradient.end as Alignment).y],
      };
    } else if (gradient is RadialGradient) {
      return {
        'type': 'radial',
        'colors': gradient.colors.map((c) => c.toARGB32()).toList(),
        'stops': gradient.stops,
        'center': [(gradient.center as Alignment).x, (gradient.center as Alignment).y],
        'radius': gradient.radius,
      };
    }
    return {};
  }

  static Gradient? _gradientFromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    final colors = (json['colors'] as List?)?.map((c) => Color(c as int)).toList();
    final stops = (json['stops'] as List?)?.map((s) => (s as num).toDouble()).toList();

    if (type == 'linear' && colors != null) {
      final begin = json['begin'] as List?;
      final end = json['end'] as List?;
      return LinearGradient(
        colors: colors,
        stops: stops,
        begin: begin != null ? Alignment(begin[0], begin[1]) : Alignment.centerLeft,
        end: end != null ? Alignment(end[0], end[1]) : Alignment.centerRight,
      );
    } else if (type == 'radial' && colors != null) {
      final center = json['center'] as List?;
      final radius = (json['radius'] as num?)?.toDouble();
      return RadialGradient(
        colors: colors,
        stops: stops,
        center: center != null ? Alignment(center[0], center[1]) : Alignment.center,
        radius: radius ?? 0.5,
      );
    }
    return null;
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