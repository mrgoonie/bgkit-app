import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'dart:io';
import 'core/constants/app_colors.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/providers/editor_provider.dart';
import 'presentation/screens/editor_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: BGKitApp(),
    ),
  );
}

class BGKitApp extends ConsumerStatefulWidget {
  const BGKitApp({super.key});

  @override
  ConsumerState<BGKitApp> createState() => _BGKitAppState();
}

class _BGKitAppState extends ConsumerState<BGKitApp> {
  @override
  void initState() {
    super.initState();

    // Handle app launch from share intent
    ReceiveSharingIntent.instance.getInitialMedia().then((List<SharedMediaFile> value) {
      if (value.isNotEmpty) {
        _handleSharedImage(value.first.path);
      }
    });

    // Handle app resume from share intent
    ReceiveSharingIntent.instance.getMediaStream().listen((List<SharedMediaFile> value) {
      if (value.isNotEmpty) {
        _handleSharedImage(value.first.path);
      }
    });
  }

  void _handleSharedImage(String imagePath) {
    final file = File(imagePath);
    if (file.existsSync()) {
      // Set the shared image in the editor provider
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(editorProvider.notifier).setSharedImage(file);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const EditorScreen()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BGKit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          foregroundColor: AppColors.textPrimary,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        sliderTheme: SliderThemeData(
          activeTrackColor: AppColors.primary,
          thumbColor: AppColors.primary,
          overlayColor: AppColors.primary.withAlpha(51),
          valueIndicatorColor: AppColors.primary,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}