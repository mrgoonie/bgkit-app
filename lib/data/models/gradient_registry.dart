import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class GradientInfo {
  final String id;
  final String name;
  final Gradient gradient;

  const GradientInfo({
    required this.id,
    required this.name,
    required this.gradient,
  });
}

class GradientRegistry {
  static const List<GradientInfo> _gradients = [
    GradientInfo(
      id: 'orange_gradient',
      name: 'Orange',
      gradient: AppColors.orangeGradient,
    ),
    GradientInfo(
      id: 'blue_gradient',
      name: 'Blue',
      gradient: AppColors.blueGradient,
    ),
    GradientInfo(
      id: 'purple_gradient',
      name: 'Purple',
      gradient: AppColors.purpleGradient,
    ),
    GradientInfo(
      id: 'sunset_gradient',
      name: 'Sunset',
      gradient: AppColors.sunsetGradient,
    ),
    GradientInfo(
      id: 'ocean_gradient',
      name: 'Ocean',
      gradient: AppColors.oceanGradient,
    ),
    GradientInfo(
      id: 'forest_gradient',
      name: 'Forest',
      gradient: AppColors.forestGradient,
    ),
    GradientInfo(
      id: 'rose_gradient',
      name: 'Rose',
      gradient: AppColors.roseGradient,
    ),
    GradientInfo(
      id: 'sky_gradient',
      name: 'Sky',
      gradient: AppColors.skyGradient,
    ),
    GradientInfo(
      id: 'lavender_gradient',
      name: 'Lavender',
      gradient: AppColors.lavenderGradient,
    ),
    GradientInfo(
      id: 'gold_gradient',
      name: 'Gold',
      gradient: AppColors.goldGradient,
    ),
  ];

  static List<GradientInfo> getAllGradients() => _gradients;

  static GradientInfo? getGradientById(String id) {
    try {
      return _gradients.firstWhere((g) => g.id == id);
    } catch (e) {
      return null;
    }
  }

  static String? getGradientId(Gradient gradient) {
    for (final gradientInfo in _gradients) {
      if (_gradientsEqual(gradientInfo.gradient, gradient)) {
        return gradientInfo.id;
      }
    }
    return null;
  }

  static bool _gradientsEqual(Gradient a, Gradient b) {
    if (a.runtimeType != b.runtimeType) return false;

    if (a is LinearGradient && b is LinearGradient) {
      return _listEquals(a.colors, b.colors) &&
             _listEquals(a.stops, b.stops) &&
             a.begin == b.begin &&
             a.end == b.end;
    }

    if (a is RadialGradient && b is RadialGradient) {
      return _listEquals(a.colors, b.colors) &&
             _listEquals(a.stops, b.stops) &&
             a.center == b.center &&
             a.radius == b.radius;
    }

    return false;
  }

  static bool _listEquals<T>(List<T>? a, List<T>? b) {
    if (a == null) return b == null;
    if (b == null || a.length != b.length) return false;
    for (int index = 0; index < a.length; index += 1) {
      if (a[index] != b[index]) return false;
    }
    return true;
  }
}