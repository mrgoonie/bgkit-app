import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/editor_state.dart';
import '../../data/models/gradient_registry.dart';
import '../providers/editor_provider.dart';

class EditorControls extends ConsumerWidget {
  const EditorControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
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
              const SizedBox(width: 12),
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
          const SizedBox(height: 12),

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
              const SizedBox(width: 12),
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
          const SizedBox(height: 14),

          // Aspect Ratio Buttons
          Row(
            children: [
              ...ref.watch(aspectRatioPresetsProvider).map((preset) =>
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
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
              const SizedBox(width: 6),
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
          const SizedBox(height: 14),

          // Quick Background Selection (Most Used Gradients)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Most Used',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(26),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'NEW',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 48,
                child: Consumer(
                  builder: (context, ref, child) {
                    final mostUsedAsync = ref.watch(mostUsedGradientsProvider);

                    return mostUsedAsync.when(
                      data: (gradients) => Row(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: gradients.length,
                              itemBuilder: (context, index) {
                                final gradientInfo = gradients[index];
                                final isSelected = editorState.backgroundType == BackgroundType.gradient &&
                                    editorState.backgroundGradient == gradientInfo.gradient;

                                return Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: GestureDetector(
                                    onTap: () => ref
                                        .read(editorProvider.notifier)
                                        .updateBackgroundGradient(gradientInfo.gradient),
                                    child: Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        gradient: gradientInfo.gradient,
                                        shape: BoxShape.circle,
                                        border: isSelected
                                            ? Border.all(
                                                color: AppColors.primary,
                                                width: 3,
                                              )
                                            : null,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withAlpha(51),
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
                            onPressed: () => _showMoreBackgrounds(context, ref),
                            icon: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: AppColors.surfaceVariant,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.more_horiz,
                                size: 16,
                                color: AppColors.textSecondary,
                              ),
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
                      loading: () => const Row(
                        children: [
                          Expanded(
                            child: Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                      error: (error, stack) => Row(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: ref.watch(backgroundGradientListProvider).length,
                              itemBuilder: (context, index) {
                                final gradient = ref.watch(backgroundGradientListProvider)[index];
                                final isSelected = editorState.backgroundType == BackgroundType.gradient &&
                                    editorState.backgroundGradient == gradient;

                                return Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: GestureDetector(
                                    onTap: () => ref
                                        .read(editorProvider.notifier)
                                        .updateBackgroundGradient(gradient),
                                    child: Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        gradient: gradient,
                                        shape: BoxShape.circle,
                                        border: isSelected
                                            ? Border.all(
                                                color: AppColors.primary,
                                                width: 3,
                                              )
                                            : null,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withAlpha(51),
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
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
        ),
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

  void _showMoreBackgrounds(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'More Backgrounds',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Solid Colors Section
            Text(
              'Solid Colors',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: ref.watch(backgroundColorListProvider).length,
                itemBuilder: (context, index) {
                  final color = ref.watch(backgroundColorListProvider)[index];

                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                        ref.read(editorProvider.notifier).updateBackgroundColor(color);
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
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
            const SizedBox(height: 20),

            // Background Images Section
            Text(
              'Background Images',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemCount: ref.watch(backgroundImageListProvider).length,
                itemBuilder: (context, index) {
                  final imagePath = ref.watch(backgroundImageListProvider)[index];

                  return GestureDetector(
                    onTap: () {
                      ref.read(editorProvider.notifier).updateBackgroundImage(imagePath);
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(26),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          imagePath,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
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
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 32,
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.border,
          ),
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
        padding: const EdgeInsets.symmetric(vertical: 6),
        minimumSize: const Size(0, 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11),
      ),
    );
  }
}