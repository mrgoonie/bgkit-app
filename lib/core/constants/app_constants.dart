class AppConstants {
  // App Info
  static const String appName = 'BGKit';
  static const String appVersion = '1.5.16';
  static const String watermarkText = 'Screenshot by BGKit.com';

  // Canvas Settings
  static const double minPadding = 0.0;
  static const double maxPadding = 100.0;
  static const double defaultPadding = 20.0;

  static const double minBorderRadius = 0.0;
  static const double maxBorderRadius = 50.0;
  static const double defaultBorderRadius = 12.0;

  static const double minShadowBlur = 0.0;
  static const double maxShadowBlur = 50.0;
  static const double defaultShadowBlur = 20.0;

  static const double minInset = 0.0;
  static const double maxInset = 50.0;
  static const double defaultInset = 0.0;

  // Aspect Ratios
  static const double aspectRatio1x1 = 1.0;
  static const double aspectRatio4x3 = 4.0 / 3.0;
  static const double aspectRatio16x9 = 16.0 / 9.0;
  static const double aspectRatioAuto = 0.0; // 0 means auto-fit to image

  // Social Media Presets
  static const Map<String, double> socialMediaAspectRatios = {
    'Auto': aspectRatioAuto,
    '1:1': aspectRatio1x1,
    '4:3': aspectRatio4x3,
    '16:9': aspectRatio16x9,
  };

  // Colors
  static const List<int> backgroundColors = [
    0xFFFF8A80, // Light red
    0xFF80CBC4, // Teal
    0xFFCE93D8, // Purple
    0xFF424242, // Dark gray
    0xFF2196F3, // Blue
    0xFF4CAF50, // Green
    0xFFFF9800, // Orange
    0xFF9C27B0, // Deep purple
  ];

  // IAP
  static const String removeWatermarkProductId = 'remove_watermark';

  // Shared Preferences Keys
  static const String keyWatermarkDisabled = 'watermark_disabled';
  static const String keyPurchaseCompleted = 'purchase_completed';
  static const String keyFirstLaunch = 'first_launch';
}