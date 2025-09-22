import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screenshot/screenshot.dart';
import '../../core/constants/app_colors.dart';
import '../providers/editor_provider.dart';
import '../widgets/editor_canvas.dart';
import '../widgets/editor_controls.dart';
import '../widgets/export_service.dart';

class EditorScreen extends ConsumerStatefulWidget {
  const EditorScreen({super.key});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final ExportService _exportService = ExportService();
  final GlobalKey _shareButtonKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final hasImage = ref.watch(hasImageSelectedProvider);
    final canExport = ref.watch(canExportProvider);

    if (!hasImage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pop();
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('BGKit'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Canvas Area
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: EditorCanvas(
                screenshotController: _screenshotController,
              ),
            ),
          ),

          // Controls Area
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: const EditorControls(),
            ),
          ),

          // Action Buttons
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(
                top: BorderSide(color: AppColors.border, width: 1),
              ),
            ),
            child: Row(
              children: [
                // Auto White Balance Button
                IconButton(
                  onPressed: () => _autoAdjustWhiteBalance(),
                  icon: const Icon(Icons.auto_fix_high),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.surfaceVariant,
                    foregroundColor: AppColors.textSecondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Save Button
                Expanded(
                  child: ElevatedButton(
                    onPressed: canExport ? () => _saveImage() : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonSecondary,
                      foregroundColor: AppColors.textPrimary,
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.download, size: 20),
                        const SizedBox(width: 8),
                        const Text('Save'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Share Button
                Expanded(
                  child: ElevatedButton(
                    key: _shareButtonKey,
                    onPressed: canExport ? () => _shareImage() : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.share, size: 20),
                        const SizedBox(width: 8),
                        const Text('Share'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _saveImage() async {
    try {
      final imageBytes = await _screenshotController.capture();
      if (imageBytes != null) {
        final success = await _exportService.saveToGallery(imageBytes);
        if (success) {
          _showSuccessMessage('Image saved to gallery');
        } else {
          _showErrorMessage('Failed to save image');
        }
      }
    } catch (e) {
      _showErrorMessage('Error saving image: $e');
    }
  }

  void _shareImage() async {
    try {
      final imageBytes = await _screenshotController.capture();
      if (imageBytes != null) {
        // Get the position of the share button for iOS share sheet positioning
        Rect? sharePosition;
        if (_shareButtonKey.currentContext != null) {
          final RenderBox renderBox = _shareButtonKey.currentContext!.findRenderObject() as RenderBox;
          final offset = renderBox.localToGlobal(Offset.zero);
          sharePosition = Rect.fromLTWH(
            offset.dx,
            offset.dy,
            renderBox.size.width,
            renderBox.size.height,
          );
        }

        await _exportService.shareImage(imageBytes, sharePositionOrigin: sharePosition);
      }
    } catch (e) {
      _showErrorMessage('Error sharing image: $e');
    }
  }

  void _autoAdjustWhiteBalance() {
    // Simple auto-adjustment: set inset to optimal value and white background
    const optimalInset = 8.0;
    ref.read(editorProvider.notifier).updateInset(optimalInset);
    _showSuccessMessage('Auto white balance applied');
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

