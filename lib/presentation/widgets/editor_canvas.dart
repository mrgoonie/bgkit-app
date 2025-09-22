import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screenshot/screenshot.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/editor_provider.dart';

class EditorCanvas extends ConsumerWidget {
  final ScreenshotController screenshotController;

  const EditorCanvas({
    super.key,
    required this.screenshotController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorProvider);

    if (editorState.selectedImage == null) {
      return Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.image_outlined,
                size: 64,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: 16),
              Text(
                'No image selected',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Center(
      child: Screenshot(
        controller: screenshotController,
        child: AspectRatio(
          aspectRatio: editorState.aspectRatio == 0
              ? _getImageAspectRatio(editorState.selectedImage!)
              : editorState.aspectRatio,
          child: Container(
            decoration: BoxDecoration(
              color: editorState.useGradient ? null : editorState.backgroundColor,
              gradient: editorState.useGradient ? editorState.backgroundGradient : null,
              borderRadius: BorderRadius.circular(editorState.borderRadius),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(77),
                  blurRadius: editorState.shadowBlur,
                  offset: Offset(0, editorState.shadowBlur * 0.3),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Main image with padding and inset
                Padding(
                  padding: EdgeInsets.all(editorState.padding),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      (editorState.borderRadius - editorState.inset).clamp(0, double.infinity),
                    ),
                    child: Container(
                      margin: EdgeInsets.all(editorState.inset),
                      child: Image.file(
                        editorState.selectedImage!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ),
                ),

                // Watermark
                if (editorState.showWatermark)
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.watermark,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        AppConstants.watermarkText,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _getImageAspectRatio(File imageFile) {
    try {
      // This is a simplified approach
      // In a real app, you'd want to decode the image to get actual dimensions
      return 1.0; // Default to square if we can't determine
    } catch (e) {
      return 1.0; // Default aspect ratio
    }
  }
}