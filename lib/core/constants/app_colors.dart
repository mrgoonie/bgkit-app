import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  // Background Colors for Screenshots
  static const Color backgroundRed = Color(0xFFFF8A80);
  static const Color backgroundTeal = Color(0xFF80CBC4);
  static const Color backgroundPurple = Color(0xFFCE93D8);
  static const Color backgroundGray = Color(0xFF424242);
  static const Color backgroundBlue = Color(0xFF2196F3);
  static const Color backgroundGreen = Color(0xFF4CAF50);
  static const Color backgroundOrange = Color(0xFFFF9800);
  static const Color backgroundDeepPurple = Color(0xFF9C27B0);

  // Top 10 Most Popular Gradients
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFFF8A80), Color(0xFFFF9800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF2196F3), Color(0xFF03DAC6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFFCE93D8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient oceanGradient = LinearGradient(
    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient forestGradient = LinearGradient(
    colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient roseGradient = LinearGradient(
    colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient skyGradient = LinearGradient(
    colors: [Color(0xFF74b9ff), Color(0xFF0984e3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient lavenderGradient = LinearGradient(
    colors: [Color(0xFFa8edea), Color(0xFFfed6e3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFfdbb2d), Color(0xFF22c1c3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // System Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;
  static const Color onSurface = Color(0xFF1E293B);
  static const Color surfaceVariant = Color(0xFFF1F5F9);

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF6366F1);
  static const Color buttonSecondary = Color(0xFFE2E8F0);

  // Border Colors
  static const Color border = Color(0xFFE2E8F0);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Helper method to get background colors list
  static List<Color> getBackgroundColors() {
    return const [
      backgroundRed,
      backgroundTeal,
      backgroundPurple,
      backgroundGray,
      backgroundBlue,
      backgroundGreen,
      backgroundOrange,
      backgroundDeepPurple,
    ];
  }

  // Helper method to get top 10 most used gradient backgrounds
  static List<Gradient> getGradientBackgrounds() {
    return const [
      orangeGradient,
      blueGradient,
      purpleGradient,
      sunsetGradient,
      oceanGradient,
      forestGradient,
      roseGradient,
      skyGradient,
      lavenderGradient,
      goldGradient,
    ];
  }

  // Helper method to get background image asset paths
  static List<String> getBackgroundImages() {
    return List.generate(40, (index) => 'assets/images/backgrounds/Rectangle-${index + 1}.png');
  }
}