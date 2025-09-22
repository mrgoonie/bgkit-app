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
                // Settings Button
                IconButton(
                  onPressed: () => _showSettingsModal(context),
                  icon: const Icon(Icons.settings),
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

          // Reset watermark for free users after save
          ref.read(editorProvider.notifier).resetWatermarkForFreeUser();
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
        await _exportService.shareImage(imageBytes);

        // Reset watermark for free users after share
        ref.read(editorProvider.notifier).resetWatermarkForFreeUser();
      }
    } catch (e) {
      _showErrorMessage('Error sharing image: $e');
    }
  }

  void _showSettingsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SettingsModal(),
    );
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

class _SettingsModal extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorProvider);

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          // Watermark Setting
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Watermark',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Switch(
                value: editorState.showWatermark,
                onChanged: editorState.isPremium
                  ? (value) => ref.read(editorProvider.notifier).toggleWatermark()
                  : (value) {
                      if (!value) {
                        // Show premium popup for free users
                        _showPremiumModal(context, ref);
                      } else {
                        ref.read(editorProvider.notifier).toggleWatermark();
                      }
                    },
                activeColor: AppColors.primary,
              ),
            ],
          ),

          if (!editorState.isPremium && !editorState.showWatermark) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.warning.withAlpha(26),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.warning.withAlpha(77),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppColors.warning,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Watermark will be restored after export',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),

          // Auto Balance Inset Setting
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Auto balance inset',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Switch(
                value: false, // TODO: Implement this feature
                onChanged: null, // Disabled for now
                activeColor: AppColors.primary,
              ),
            ],
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _showPremiumModal(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Free Version'),
        content: const Text(
          'Thank you for using BGKit!\n\n'
          'Watermark has been reset to default.\n'
          'Please consider buying the app to remove it and support the creator.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Skip'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement IAP
              ref.read(editorProvider.notifier).upgradeToPremium();
            },
            child: const Text('Buy App'),
          ),
        ],
      ),
    );
  }
}