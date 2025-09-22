import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/editor_state.dart';
import '../providers/editor_provider.dart';

class EditorControls extends ConsumerWidget {
  const EditorControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorProvider);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Sliders Row 1
          Row(
            children: [
              Expanded(
                child: _SliderControl(
                  label: 'Shadow',
                  value: editorState.shadowBlur,
                  min: AppConstants.minShadowBlur,
                  max: AppConstants.maxShadowBlur,
                  onChanged: (value) =>
                      ref.read(editorProvider.notifier).updateShadowBlur(value),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _SliderControl(
                  label: 'Border Radius',
                  value: editorState.borderRadius,
                  min: AppConstants.minBorderRadius,
                  max: AppConstants.maxBorderRadius,
                  onChanged: (value) =>
                      ref.read(editorProvider.notifier).updateBorderRadius(value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Sliders Row 2
          Row(
            children: [
              Expanded(
                child: _SliderControl(
                  label: 'Padding',
                  value: editorState.padding,
                  min: AppConstants.minPadding,
                  max: AppConstants.maxPadding,
                  onChanged: (value) =>
                      ref.read(editorProvider.notifier).updatePadding(value),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _SliderControl(
                  label: 'Inset',
                  value: editorState.inset,
                  min: AppConstants.minInset,
                  max: AppConstants.maxInset,
                  onChanged: (value) =>
                      ref.read(editorProvider.notifier).updateInset(value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Aspect Ratio Buttons
          Row(
            children: [
              ...ref.watch(aspectRatioPresetsProvider).map((preset) =>
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _AspectRatioButton(
                      label: preset.name,
                      isSelected: editorState.aspectRatioName == preset.name,
                      onPressed: () => ref
                          .read(editorProvider.notifier)
                          .selectAspectRatioPreset(preset),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => _showSocialMediaPresets(context, ref),
                icon: const Icon(Icons.more_horiz),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surfaceVariant,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Color Palette
          SizedBox(
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: ref.watch(backgroundColorListProvider).length,
                    itemBuilder: (context, index) {
                      final color = ref.watch(backgroundColorListProvider)[index];
                      final isSelected = !editorState.useGradient &&
                          editorState.backgroundColor == color;

                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: GestureDetector(
                          onTap: () => ref
                              .read(editorProvider.notifier)
                              .updateBackgroundColor(color),
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: AppColors.primary,
                                      width: 3,
                                    )
                                  : null,
                              boxShadow: [
                                BoxShadow(
                                  color: color.withAlpha(77),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () => _showGradientPicker(context, ref),
                  icon: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      gradient: AppColors.purpleGradient,
                      shape: BoxShape.circle,
                    ),
                    child: editorState.useGradient
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.surfaceVariant,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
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

  void _showSocialMediaPresets(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Social Media Sizes',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ...ref.watch(socialMediaPresetsProvider).map((preset) =>
              ListTile(
                title: Text(preset.name),
                subtitle: Text(preset.description),
                onTap: () {
                  ref.read(editorProvider.notifier).selectSocialMediaPreset(preset);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showGradientPicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Gradient Backgrounds',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: ref.watch(backgroundGradientListProvider).length,
                itemBuilder: (context, index) {
                  final gradient = ref.watch(backgroundGradientListProvider)[index];

                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: GestureDetector(
                      onTap: () {
                        ref.read(editorProvider.notifier).updateBackgroundGradient(gradient);
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 80,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: gradient,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(26),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SliderControl extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const _SliderControl({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.border,
        ),
      ],
    );
  }
}

class _AspectRatioButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  const _AspectRatioButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.primary : AppColors.surfaceVariant,
        foregroundColor: isSelected ? Colors.white : AppColors.textSecondary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}